# apply_lettering_svg.py - swap the tail-number glyphs in the fin artwork for the
# letterforms in lettering.svg (2026-11-07, within rev 6).
#
#   python apply_lettering_svg.py [lettering.svg] [src.eps] [dst.eps]
#
#   * lettering.svg : the tail number as filled outlines, one glyph per line down an
#     A4 page, each glyph rotated 90 deg (Illustrator export, nonzero fill). Defaults
#     to lettering.svg next to this script.
#   * src.eps : artwork to edit; the ten glyphs in the y 65..90 band (the old tail
#     number) are removed, everything else (eye, AuPt Industries) is kept.
#     Defaults to stl/fin_blade_std_2colour.eps - BACK IT UP to stl/superseded first.
#   * dst.eps : output (plain make_fin_eps.py format); defaults to src.eps in place.
#   * Placement: x-height = the old number's 12.1 mm cap height, baseline on the old
#     baseline, left-aligned on the old number's start (lines up with AuPt Industries).
#   * Then rebuild:  python make_fin_3mf_from_eps.py stl/fin_blade_std_2colour.eps
#       stl/fin_blade_std_2colour.3mf --body stl/fin_blade_std_plain.stl --two-sided 1.5 --png
import os, re, sys
import numpy as np
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import epsfin
from shapely import affinity
from shapely.geometry import Polygon, LineString
from shapely.ops import unary_union, polygonize

HERE = os.path.dirname(os.path.abspath(__file__))
args = sys.argv[1:]
SVG = args[0] if len(args) > 0 else os.path.join(HERE, 'lettering.svg')
SRC = args[1] if len(args) > 1 else os.path.join(HERE, 'stl', 'fin_blade_std_2colour.eps')
DST = args[2] if len(args) > 2 else SRC

# ---------------- minimal SVG path parser (M/L/H/V/C/S/Z, abs+rel) ----------------
CMD_RE = re.compile(r'([MmLlHhVvCcSsQqTtAaZz])|(-?\d*\.?\d+(?:e[+-]?\d+)?)', re.I)

def parse_path(d):
    toks = [(m.group(1), m.group(2)) for m in CMD_RE.finditer(d)]
    i = 0; cmd = None
    cx = cy = sx = sy = 0.0; px = py = None
    rings = []; cur = []
    def flush():
        nonlocal cur
        if len(cur) >= 3: rings.append(np.array(cur))
        cur = []
    def nums(n):
        nonlocal i
        out = []
        while len(out) < n:
            c, v = toks[i]; i += 1
            assert v is not None, f'expected number, got {c}'
            out.append(float(v))
        return out
    def bez(p0, p1, p2, p3):
        for t in np.linspace(0, 1, 9)[1:]:
            cur.append(((1-t)**3*p0[0] + 3*(1-t)**2*t*p1[0] + 3*(1-t)*t**2*p2[0] + t**3*p3[0],
                        (1-t)**3*p0[1] + 3*(1-t)**2*t*p1[1] + 3*(1-t)*t**2*p2[1] + t**3*p3[1]))
    while i < len(toks):
        c, v = toks[i]
        if c is not None:
            cmd = c; i += 1
            if cmd in 'Zz':
                flush(); cx, cy = sx, sy; px = py = None
                continue
        if cmd in 'Mm':
            x, y = nums(2)
            if cmd == 'm': x += cx; y += cy
            flush(); cx, cy = sx, sy = x, y; cur = [(x, y)]; px = py = None
            cmd = 'L' if cmd == 'M' else 'l'
        elif cmd in 'Ll':
            x, y = nums(2)
            if cmd == 'l': x += cx; y += cy
            cur.append((x, y)); cx, cy = x, y; px = py = None
        elif cmd in 'Hh':
            x, = nums(1)
            if cmd == 'h': x += cx
            cur.append((x, cy)); cx = x; px = py = None
        elif cmd in 'Vv':
            y, = nums(1)
            if cmd == 'v': y += cy
            cur.append((cx, y)); cy = y; px = py = None
        elif cmd in 'Cc':
            x1, y1, x2, y2, x, y = nums(6)
            if cmd == 'c':
                x1 += cx; y1 += cy; x2 += cx; y2 += cy; x += cx; y += cy
            bez((cx, cy), (x1, y1), (x2, y2), (x, y)); px, py = x2, y2; cx, cy = x, y
        elif cmd in 'Ss':
            x2, y2, x, y = nums(4)
            if cmd == 's':
                x2 += cx; y2 += cy; x += cx; y += cy
            x1 = 2*cx - px if px is not None else cx
            y1 = 2*cy - py if py is not None else cy
            bez((cx, cy), (x1, y1), (x2, y2), (x, y)); px, py = x2, y2; cx, cy = x, y
        else:
            raise ValueError(f'unhandled SVG path command {cmd}')
    flush()
    return rings

def load_svg(path):
    txt = open(path, encoding='utf-8').read()
    rings = []
    for d in re.findall(r'<path[^>]*\bd="([^"]+)"', txt):
        rings += parse_path(d)
    return epsfin.rings_to_region(rings, False)        # SVG default fill rule = nonzero

# ---------------- pull the old art apart ----------------
fills = epsfin.parse_eps(SRC)
regions = epsfin.composite(fills)
body_col, body, inlays = epsfin.split_body(regions)
(white_col, white), = inlays.items()
polys = epsfin.polys(white)
old = [p for p in polys if 65 < p.centroid.y < 90]     # AuPt text is y 55-61, eye 167+
keep = [p for p in polys if not (65 < p.centroid.y < 90)]
assert len(old) == 10, f'expected 10 old tail-number glyphs, got {len(old)}'
ob = unary_union(old).bounds
print('old number bounds  x %.1f..%.1f  y %.1f..%.1f' % (ob[0], ob[2], ob[1], ob[3]))
base_old, cap_old = 69.2, 81.3                          # old glyph band baseline / cap

# ---------------- place the new lettering ----------------
g = load_svg(SVG)
g = affinity.scale(g, 1, -1, origin=(0, 0))             # SVG y-down -> y-up
g = affinity.rotate(g, 90, origin=(0, 0))               # column -> reading left-to-right
# baseline / x-height straight off the glyphs: bottoms are the baseline, the most
# common glyph top is the x-height (ascenders f/l/k rise above it)
gp = sorted((p for p in (g.geoms if hasattr(g, 'geoms') else [g])), key=lambda p: p.bounds[0])
BASE = min(p.bounds[1] for p in gp)
tops = sorted(p.bounds[3] for p in gp)
XH = tops[len(tops) // 2]
nb = g.bounds
s = (cap_old - base_old) / (XH - BASE)
g = affinity.scale(g, s, s, origin=(0, 0))
g = affinity.translate(g, ob[0] - nb[0] * s, base_old - BASE * s)
nb2 = g.bounds
print('new number bounds  x %.1f..%.1f  y %.1f..%.1f  (scale %.4f)' % (nb2[0], nb2[2], nb2[1], nb2[3], s))

# body from composite() has holes where the art sits - the full silhouette is body+white
silhouette = unary_union([body, white])
assert g.difference(silhouette).area < 0.01, 'new lettering falls outside the fin outline'
assert g.difference(silhouette.buffer(-2.0)).area < 0.01, 'new lettering within 2 mm of the fin edge'
assert g.intersection(unary_union(keep)).area < 0.01, 'new lettering overlaps other artwork'
new_white = unary_union(keep + list(g.geoms if hasattr(g, 'geoms') else [g]))

# ---------------- write plain EPS (make_fin_eps.py format) ----------------
PT = 72 / 25.4
layers = [('fin_body', silhouette, body_col), ('artwork_1', new_white, white_col)]
allb = np.array([l[1].bounds for l in layers])
minx, miny = allb[:, 0].min(), allb[:, 1].min()
maxx, maxy = allb[:, 2].max(), allb[:, 3].max()
def ring(coords):
    r = [f'{(x-minx)*PT:.3f} {(y-miny)*PT:.3f} {"m" if i == 0 else "l"}' for i, (x, y) in enumerate(coords)]
    return '\n'.join(r + ['h'])
out = ['%!PS-Adobe-3.0 EPSF-3.0',
 f'%%BoundingBox: 0 0 {int(np.ceil((maxx-minx)*PT))} {int(np.ceil((maxy-miny)*PT))}',
 f'%%HiResBoundingBox: 0 0 {(maxx-minx)*PT:.3f} {(maxy-miny)*PT:.3f}',
 f'%%Title: {os.path.basename(DST)} - plan view, 1:1 (mm), tail number from {os.path.basename(SVG)}',
 '%%Creator: apply_lettering_svg.py', '%%EndComments',
 '/m {moveto} def /l {lineto} def /h {closepath} def', '0.5 setlinewidth 1 setlinejoin']
for name, gg, c in layers:
    out.append(f'% ---- layer: {name} ----')
    for p in epsfin.polys(gg):
        path = ring(p.exterior.coords) + ''.join('\n' + ring(i.coords) for i in p.interiors)
        out.append(f'gsave newpath\n{path}\n{c[0]:.3f} {c[1]:.3f} {c[2]:.3f} setrgbcolor eofill grestore')
out.append('showpage\n%%EOF')
open(DST, 'w').write('\n'.join(out))
print('wrote', DST, f'({maxx-minx:.1f} x {maxy-miny:.1f} mm, body colour {body_col}, inlay {white_col})')
