# epsfin.py - shared helpers for the AuPt fin artwork pipeline
#   parse_eps(path)       -> list of (rgb, shapely geometry) fills in paint order
#                            (plain EPS from make_fin_eps.py OR Illustrator EPS incl. live Type 1 text)
#   composite(fills)      -> {rgb: region}  painter's-order composite
#   split_body(regions)   -> (body_rgb, body_region, {rgb: inlay_region})  largest area = body
#   outline_of_mesh(mesh) -> shapely region of the part's plan view (slice at mid-thickness)
#   find_tab(region)      -> (tab_centre, span_dir_unit) from the 44 mm root tab
#   register(src, dst)    -> shapely affine matrix mapping src plan onto dst plan (tab-based, 8 symmetries)
import re, math
import numpy as np
from shapely.geometry import Polygon, MultiPolygon, LineString
from shapely.ops import unary_union, polygonize
from shapely import affinity
MM = 25.4 / 72

def parse_eps(src):
    # =====================================================================
    # 1. read file, skip DOS binary header, isolate page content
    # =====================================================================
    raw = open(src, 'rb').read()
    ps = raw.find(b'%!PS')
    txt = raw[ps:].decode('latin-1') if ps >= 0 else raw.decode('latin-1')
    txt = txt.replace('\r\n', '\n').replace('\r', '\n')
    illustrator = '%%BeginProlog' in txt
    if illustrator:
        a = txt.find('%%EndSetup'); a = txt.find('\n', a) + 1 if a >= 0 else txt.find('%%EndProlog')
        b = txt.find('%%PageTrailer'); b = b if b >= 0 else txt.find('%%Trailer')
        page = txt[a:b]
    else:
        page = txt
    
    # ---- pull embedded Type 1 subset fonts out of the stream -------------
    fonts = {}    # fontname -> {'enc': {code: glyphname}, 'glyphs': {name: T1CharString}}
    def parse_t1(block):
        from fontTools.misc import eexec
        from fontTools.misc.psCharStrings import T1CharString
        name = re.search(r'/FontName\s*/(\S+)\s+def', block).group(1)
        enc = {int(c): g for c, g in re.findall(r'dup\s+(\d+)\s*/(\S+)\s+put', block.split('/CharStrings')[0])}
        if 'StandardEncoding def' in block:
            from fontTools.t1Lib import StandardEncoding
            enc = {i: g for i, g in enumerate(StandardEncoding) if g != '.notdef'}
        leniv = re.search(r'/lenIV\s+(\d+)', block); leniv = int(leniv.group(1)) if leniv else 4
        def dec(hexs):
            data = bytes.fromhex(re.sub(r'\s', '', hexs))
            return eexec.decrypt(data, 4330)[0][leniv:]
        subrs = []
        for idx, hx in re.findall(r'dup\s+(\d+)\s+<([0-9A-Fa-f\s]*)>\s*\|', block.split('/Subrs')[1].split('/CharStrings')[0] if '/Subrs' in block else ''):
            i = int(idx)
            while len(subrs) <= i: subrs.append(None)
            subrs[i] = T1CharString(dec(hx))
        for s in subrs:
            if s is not None: s.subrs = subrs
        glyphs = {}
        for g, hx in re.findall(r'/(\S+)\s+<([0-9A-Fa-f\s]*)>\s*\|-', block.split('/CharStrings')[1]):
            glyphs[g] = T1CharString(dec(hx), subrs=subrs)
        return name, {'enc': enc, 'glyphs': glyphs}
    for blk in re.findall(r'%ADOBeginSubsetFont.*?%ADOEndSubsetFont', page, re.S):
        try:
            n, f = parse_t1(blk); fonts[n] = f
        except Exception as ex:
            print('WARN: could not parse embedded font:', ex)
    page = re.sub(r'%ADOBeginSubsetFont.*?%ADOEndSubsetFont', '', page, flags=re.S)
    page = re.sub(r'%ADOBeginClientInjection.*?%ADOEndClientInjection', '', page, flags=re.S)
    page = re.sub(r'%[^\n]*', '', page)            # comments
    
    # glyph outline -> list of rings (font units, 1000/em), curves flattened
    from fontTools.pens.basePen import BasePen
    class FlatPen(BasePen):
        def __init__(self):
            super().__init__(None); self.rings = []; self.cur = []
        def _moveTo(self, p): self._close(); self.cur = [p]
        def _lineTo(self, p): self.cur.append(p)
        def _curveToOne(self, p1, p2, p3):
            p0 = np.array(self.cur[-1]); p1, p2, p3 = map(np.array, (p1, p2, p3))
            for t in np.linspace(0, 1, 9)[1:]:
                self.cur.append(tuple((1-t)**3*p0 + 3*(1-t)**2*t*p1 + 3*(1-t)*t**2*p2 + t**3*p3))
        def _closePath(self): self._close()
        def _endPath(self): self._close()
        def _close(self):
            if len(self.cur) >= 3: self.rings.append(np.array(self.cur))
            self.cur = []
    glyph_cache = {}
    def glyph_rings(font, gname):
        key = (id(font), gname)
        if key not in glyph_cache:
            pen = FlatPen()
            try: font['glyphs'][gname].draw(pen)
            except KeyError: pass
            pen._close(); glyph_cache[key] = pen.rings
        return glyph_cache[key]
    
    # =====================================================================
    # 2. tokenise & interpret
    # =====================================================================
    tok_re = re.compile(r'\((?:\\.|[^\\)])*\)|<[0-9A-Fa-f\s]*>|[\[\]{}]|/?[^\s\[\]{}()<>/]+')
    toks = tok_re.findall(page)
    # strip "/name {proc} def" definitions so their bodies don't execute
    clean = []; i = 0
    while i < len(toks):
        if toks[i].startswith('/') and i + 1 < len(toks) and toks[i + 1] == '{':
            depth = 0; j = i + 1
            while j < len(toks):
                if toks[j] == '{': depth += 1
                elif toks[j] == '}':
                    depth -= 1
                    if depth == 0: break
                j += 1
            i = j + 1
            if i < len(toks) and toks[i] == 'def': i += 1
            continue
        clean.append(toks[i]); i += 1
    toks = clean
    alias = {'m': 'moveto', 'l': 'lineto', 'c': 'curveto', 'h': 'closepath', 'L': 'lineto', 'M': 'moveto',
             'C': 'curveto', 'mo': 'moveto', 'li': 'lineto', 'cv': 'curveto', 'cp': 'closepath',
             'f': 'fill', 'F': 'fill', 'ef': 'eofill', 'rg': 'setrgbcolor', 'rgb': 'setrgbcolor',
             'g': 'setgray', 'gry': 'setgray', 'k': 'setcmykcolor', 'cmyk': 'setcmykcolor',
             'S': 'stroke', 's': 'stroke', '@': 'stroke', 'n': 'newpath', 'np': 'newpath',
             'ct': 'concat', 'clp': 'clip', 'eclp': 'eoclip'}
    
    def mat_mul(a, b):   # PostScript: a then b  ( [a b c d e f] )
        a11, a12, a21, a22, a31, a32 = a; b11, b12, b21, b22, b31, b32 = b
        return [a11*b11 + a12*b21, a11*b12 + a12*b22, a21*b11 + a22*b21, a21*b12 + a22*b22,
                a31*b11 + a32*b21 + b31, a31*b12 + a32*b22 + b32]
    def xform(m, x, y): return (m[0]*x + m[2]*y + m[4], m[1]*x + m[3]*y + m[5])
    
    class GS:
        def __init__(s, ctm, col, fm, font): s.ctm, s.col, s.fm, s.font = ctm, col, fm, font
    ctm = [1, 0, 0, 1, 0, 0]; col = (0.0, 0.0, 0.0); fontmat = [1, 0, 0, 1, 0, 0]; curfont = None
    gstack = []; stack = []; rings = []; cur = []; curpt = None
    fills = []          # (colour, shapely geometry) in paint order
    def flush_ring():
        nonlocal cur
        if len(cur) >= 3: rings.append(np.array(cur))
        cur = []
    def rings_to_region(rs, evenodd):
        """fill a set of closed rings (already in mm) with the nonzero or even-odd rule"""
        rs = [r for r in rs if len(r) >= 3]
        if not rs: return None
        segs = [LineString(np.vstack([r, r[:1]])) for r in rs]
        faces = list(polygonize(unary_union(segs)))
        if not faces: return None
        rp = []
        for r in rs:
            try:
                pg = Polygon(r)
                if not pg.is_valid: pg = pg.buffer(0)
                rp.append((pg, 1 if Polygon(r).exterior.is_ccw else -1))
            except Exception: pass
        keep = []
        for f in faces:
            pt = f.representative_point(); w = 0
            for pg, sgn in rp:
                if pg.contains(pt): w += sgn
            if (w % 2 == 1) if evenodd else (w != 0): keep.append(f)
        if not keep: return None
        return unary_union(keep).buffer(0)
    def do_fill(evenodd):
        nonlocal rings
        flush_ring()
        if rings:
            g = rings_to_region([r * MM for r in rings], evenodd)
            if g is not None and not g.is_empty: fills.append((col, g))
        rings = []
    def popn(n):
        v = stack[-n:]; del stack[-n:]; return [float(x) for x in v]
    def show_text(s, widths=None):
        """draw string s at curpt with current font & font matrix; advance by widths (user units)"""
        nonlocal curpt
        if curfont is None or curpt is None: return
        m = mat_mul(fontmat, ctm)                     # glyph space (after /1000) -> device
        x, y = curpt
        for i, ch in enumerate(s):
            gname = curfont['enc'].get(ord(ch))
            grs = glyph_rings(curfont, gname) if gname else []
            if grs:
                gm = mat_mul([0.001, 0, 0, 0.001, 0, 0], mat_mul(fontmat, [1, 0, 0, 1, x, y]))
                gm = mat_mul(gm, ctm)
                trs = [np.array([xform(gm, px, py) for px, py in r]) * MM for r in grs]
                g = rings_to_region(trs, False)
                if g is not None and not g.is_empty: fills.append((col, g))
            adv = widths[i] if widths and i < len(widths) else 0.0
            dx, dy = adv, 0                              # xshow: advance along x in user space
            x += dx; y += dy
        curpt = (x, y)
    
    pending_str = None; pending_arr = None; arrays = []  # array parsing
    i = 0
    while i < len(toks):
        t = toks[i]; i += 1
        if t == '[': arrays.append([]); continue
        if t == ']':
            arr = arrays.pop()
            (arrays[-1] if arrays else stack).append(arr); continue
        if arrays:
            try: arrays[-1].append(float(t))
            except ValueError: arrays[-1].append(t)
            continue
        if t.startswith('('):
            stack.append(t); continue
        try: stack.append(float(t)); continue
        except ValueError: pass
        t = alias.get(t, t)
        if t == 'moveto':
            flush_ring(); x, y = popn(2); curpt = (x, y); cur = [xform(ctm, x, y)]; stack.clear()
        elif t == 'lineto':
            x, y = popn(2); cur.append(xform(ctm, x, y)); curpt = (x, y); stack.clear()
        elif t == 'curveto':
            v = popn(6); p0 = np.array(cur[-1]) if cur else np.array(xform(ctm, *curpt))
            p1, p2, p3 = (np.array(xform(ctm, v[0], v[1])), np.array(xform(ctm, v[2], v[3])), np.array(xform(ctm, v[4], v[5])))
            for s in np.linspace(0, 1, 9)[1:]:
                cur.append(tuple((1-s)**3*p0 + 3*(1-s)**2*s*p1 + 3*(1-s)*s**2*p2 + s**3*p3))
            curpt = (v[4], v[5]); stack.clear()
        elif t == 'closepath': flush_ring()
        elif t in ('fill', 'eofill'): do_fill(t == 'eofill')
        elif t in ('stroke', 'newpath', 'clip', 'eoclip', 'showpage'): flush_ring(); rings = []
        elif t == 'setrgbcolor': col = tuple(round(v, 3) for v in popn(3)); stack.clear()
        elif t == 'setgray': g = round(popn(1)[0], 3); col = (g, g, g); stack.clear()
        elif t == 'setcmykcolor':
            c, m_, y_, k_ = popn(4); col = tuple(round((1 - v) * (1 - k_), 3) for v in (c, m_, y_)); stack.clear()
        elif t == 'gsave': gstack.append(GS(list(ctm), col, list(fontmat), curfont))
        elif t == 'grestore':
            if gstack: g_ = gstack.pop(); ctm, col, fontmat, curfont = g_.ctm, g_.col, g_.fm, g_.font
        elif t == 'concat':
            if stack and isinstance(stack[-1], list): ctm = mat_mul([float(v) for v in stack.pop()], ctm)
            stack.clear()
        elif t == 'scale':
            sx, sy = popn(2); ctm = mat_mul([sx, 0, 0, sy, 0, 0], ctm); stack.clear()
        elif t == 'translate':
            tx, ty = popn(2); ctm = mat_mul([1, 0, 0, 1, tx, ty], ctm); stack.clear()
        elif t == 'rotate':
            a = math.radians(popn(1)[0]); ctm = mat_mul([math.cos(a), math.sin(a), -math.sin(a), math.cos(a), 0, 0], ctm); stack.clear()
        elif t == 'msf':      # fontname [matrix] msf
            fm = stack.pop() if stack and isinstance(stack[-1], list) else [1, 0, 0, 1, 0, 0]
            fontmat = [float(v) for v in fm]
            fname = None
            for s in reversed(stack):
                if isinstance(s, str) and not s.startswith('('): fname = s; break
            if fname:
                base = re.sub(r'\*\d+$', '', fname); base = base.split('+')[-1]
                curfont = fonts.get(base) or next((f for n, f in fonts.items() if n.endswith(base)), None)
            stack.clear()
        elif t in ('xsh', 'xshow'):
            w = stack.pop() if stack and isinstance(stack[-1], list) else None
            s = stack.pop() if stack else ''
            show_text(s[1:-1], [float(v) for v in w] if w else None); stack.clear()
        elif t in ('show', 'sh'):
            s = stack.pop() if stack else ''; show_text(s[1:-1]); stack.clear()
        elif t in ('ashow', 'awidthshow', 'widthshow'):
            s = stack.pop() if stack else ''; show_text(s[1:-1]); stack.clear()
        else:
            if t in ('def', 'nf', 'uf', 'pgsv', 'pgrs', 'sop', 'lw', 'lc', 'lj', 'ml', 'dsh', 'sadj',
                     'add_res', 'del_res', 'gx', 'exec', 'get', 'end', 'begin', 'pop', 'if', 'ifelse',
                     'known', 'copy', 'setlinewidth', 'setlinejoin', 'setlinecap', 'setmiterlimit',
                     'setdash', 'findfont', 'ct_VMDictPut', 'setflat', 'eq'):
                stack.clear()
            else:
                stack.append(t)          # unknown name: keep as a name (font names etc.)
    
    if not fills: sys.exit('no filled paths found in EPS')
    
    
    return fills

def composite(fills):
    regions = {}
    for c, g in fills:
        g = g.buffer(0)
        for k in list(regions):
            if k != c: regions[k] = regions[k].difference(g)
        regions[c] = regions[c].union(g) if c in regions else g
    return {k: v for k, v in regions.items() if not v.is_empty and v.area > 0.05}

def split_body(regions):
    order = sorted(regions, key=lambda k: -regions[k].area)
    return order[0], regions[order[0]], {k: regions[k] for k in order[1:]}

def polys(g):
    if g is None or g.is_empty: return []
    return [p for p in (g.geoms if hasattr(g, 'geoms') else [g]) if isinstance(p, Polygon)]

def outline_of_mesh(mesh, z=None):
    if z is None: z = (mesh.bounds[0][2] + mesh.bounds[1][2]) / 2
    sec = mesh.section(plane_origin=[0, 0, z], plane_normal=[0, 0, 1])
    return rings_to_region([s[:, :2] for s in sec.discrete], True)

def rings_to_region(rs, evenodd):
    """fill a set of closed rings with the nonzero or even-odd rule"""
    rs = [np.asarray(r) for r in rs if len(r) >= 3]
    if not rs: return None
    segs = [LineString(np.vstack([r, r[:1]])) for r in rs]
    faces = list(polygonize(unary_union(segs)))
    if not faces: return None
    rp = []
    for r in rs:
        try:
            pg = Polygon(r)
            if not pg.is_valid: pg = pg.buffer(0)
            rp.append((pg, 1 if Polygon(r).exterior.is_ccw else -1))
        except Exception: pass
    keep = []
    for f in faces:
        pt = f.representative_point(); w = 0
        for pg, sgn in rp:
            if pg.contains(pt): w += sgn
        if (w % 2 == 1) if evenodd else (w != 0): keep.append(f)
    if not keep: return None
    return unary_union(keep).buffer(0)

def find_tab(region, tab_c=44.0):
    """root tab = the only feature narrower than ~tab_c (morphological opening removes it).
    Returns (anchor, span_dir, tab): anchor = centre of the tab's FREE end, span_dir = unit
    vector from the free end toward the blade, snapped to the nearest 90 deg."""
    r = tab_c / 2 + 2
    region = Polygon(max(polys(region), key=lambda p: p.area).exterior)   # outer outline only
    blade = region.buffer(-r).buffer(r)
    tab = max(polys(region.difference(blade)), key=lambda p: p.area)
    tc = np.array(tab.centroid.coords[0]); bc = np.array(blade.centroid.coords[0])
    d = bc - tc; ang = round(math.degrees(math.atan2(d[1], d[0])) / 90) * 90
    d = np.array([math.cos(math.radians(ang)), math.sin(math.radians(ang))])
    pts = np.array(tab.exterior.coords); proj = pts @ d
    far = pts[proj <= proj.min() + 1.5]
    anchor = np.array([far[:, 0].mean(), far[:, 1].mean()])
    # centre the anchor across the tab (perpendicular direction)
    n = np.array([-d[1], d[0]]); pp = pts @ n
    anchor = anchor - n * (anchor @ n) + n * (pp.min() + pp.max()) / 2
    return anchor, d, tab

def register(src_region, dst_region):
    """affine (shapely 6-tuple) that maps src plan view onto dst plan view.
    Aligns tab centre + span direction, then picks the mirror that overlaps best."""
    sc, sd, _ = find_tab(src_region); dc, dd, _ = find_tab(dst_region)
    ang = math.degrees(math.atan2(dd[1], dd[0]) - math.atan2(sd[1], sd[0]))
    best = None
    for mirror in (False, True):
        g = src_region
        if mirror:   # mirror across the span axis through the tab centre
            g = affinity.scale(g, 1, -1, origin=(sc[0], sc[1]))
            # after mirroring about the x axis the span direction flips its y
            sdm = np.array([sd[0], -sd[1]])
        else: sdm = sd
        a = math.degrees(math.atan2(dd[1], dd[0]) - math.atan2(sdm[1], sdm[0]))
        g = affinity.rotate(g, a, origin=(sc[0], sc[1]))
        g = affinity.translate(g, dc[0] - sc[0], dc[1] - sc[1])
        score = g.intersection(dst_region).area / g.union(dst_region).area
        if best is None or score > best[0]: best = (score, mirror, a)
    score, mirror, a = best
    # compose the matrix: (mirror) -> rotate about sc -> translate
    m = [1, 0, 0, 1, 0, 0]
    def comp(m2, m1):   # apply m1 then m2   (shapely [a,b,d,e,xoff,yoff])
        a1,b1,d1,e1,x1,y1 = m1; a2,b2,d2,e2,x2,y2 = m2
        return [a2*a1+b2*d1, a2*b1+b2*e1, d2*a1+e2*d1, d2*b1+e2*e1, a2*x1+b2*y1+x2, d2*x1+e2*y1+y2]
    if mirror: m = comp([1,0,0,-1,0,2*sc[1]], m)
    ca, sa = math.cos(math.radians(a)), math.sin(math.radians(a))
    m = comp([ca,-sa,sa,ca, sc[0]-ca*sc[0]+sa*sc[1], sc[1]-sa*sc[0]-ca*sc[1]], m)
    m = comp([1,0,0,1, dc[0]-sc[0], dc[1]-sc[1]], m)
    return m, score
