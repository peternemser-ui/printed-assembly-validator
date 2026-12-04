# make_fin_art.py - rebuild the blade artwork EPS with a REAL Eye of Horus.
#
#   python make_fin_art.py [--body stl/fin_blade_std_plain.stl] [--art stl/fin_blade_std_rev5.eps]
#                          [-o out.eps] [--eye-h 100] [--eye-at 0.66] [--eye-face aft] [--png]
#
# The glyph the Illustrator EPS carried was not a wedjat - the parse left a vertical almond,
# a loose spiral and a stray stroke, no brow, no tail.  This keeps the lettering groups from
# the existing artwork, throws away the outboard-most group (the broken eye) and drops in the
# genuine hieroglyph from wedjat.py (U+13080, Segoe UI Historic).
#
#   --eye-h    height of the eye brow-to-tail, i.e. its extent along the SPAN, mm.  The glyph is
#              1.389 : 1 (w:h), so its CHORD extent comes out 1.389x this - keep that under the
#              local chord with room to spare.
#   --eye-at   span station of the eye centre, as a fraction of the exposed blade (0 = root)
#   --eye-face "fwd" looks toward the leading edge, "aft" toward the trailing edge
#
# Output is a 1:1 plan-view EPS in the same format make_fin_eps.py writes, so it goes straight
# into Illustrator or into make_fin_3mf_from_eps.py.
#
# AuPt Industries LLC - rev 1 - 2026-10-27
# =====================================================================

import os, sys
import numpy as np
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import epsfin, wedjat, trimesh
from shapely.geometry import box
from shapely.ops import unary_union
from shapely import affinity

opts = sys.argv[1:]
def opt(name, default, conv=str):
    return conv(opts[opts.index(name) + 1]) if name in opts else default

BODY   = opt('--body', 'stl/fin_blade_std_plain.stl')
ART    = opt('--art',  'stl/fin_blade_std_rev5.eps')
DST    = opt('-o',     'stl/fin_blade_std_rev5.eps')
EYE_H  = opt('--eye-h',  100.0, float)     # along the chord
EYE_AT = opt('--eye-at', 0.66,  float)
FACE   = opt('--eye-face', 'fwd')
PT     = 72 / 25.4

# ---------- the body outline we are drawing on ----------
mesh = trimesh.load(BODY)
if isinstance(mesh, trimesh.Scene):
    mesh = max(mesh.geometry.values(), key=lambda g: g.volume)
body = epsfin.outline_of_mesh(mesh)
bx0, by0, bx1, by1 = body.bounds
body = affinity.translate(body, -bx0, -by0)          # origin at the tab's free corner
bw, bh = bx1 - bx0, by1 - by0
tab_c, _, _ = epsfin.find_tab(body)
root_x = 40.0                                        # TAB_L - the socket mouth
print('body %.1f x %.1f mm, root at x = %.0f, exposed span %.1f mm' % (bw, bh, root_x, bw - root_x))

# ---------- keep the lettering, bin the broken eye ----------
art_col, art_body, inlays = epsfin.split_body(epsfin.composite(epsfin.parse_eps(ART)))
M, score = epsfin.register(art_body, body)
art = unary_union([affinity.affine_transform(g, M) for g in inlays.values()])
inlay_col = max(inlays, key=lambda c: inlays[c].area)
print('artwork registered on %s (overlap %.0f%%)' % (os.path.basename(ART), score * 100))

groups, parts = [], sorted(epsfin.polys(art), key=lambda p: p.bounds[0])
for p in parts:                                      # same span-overlap grouping the 3MF build uses
    x0, x1 = p.bounds[0], p.bounds[2]
    for gr in groups:
        if x0 <= gr['x1'] + 1.0 and x1 >= gr['x0'] - 1.0:
            gr['p'].append(p); gr['x0'] = min(gr['x0'], x0); gr['x1'] = max(gr['x1'], x1); break
    else:
        groups.append({'p': [p], 'x0': x0, 'x1': x1})
groups.sort(key=lambda gr: gr['x0'])
for i, gr in enumerate(groups):
    b = unary_union(gr['p']).bounds
    print('   group %d: %2d polys  X %6.1f..%6.1f  Y %6.1f..%6.1f%s'
          % (i, len(gr['p']), b[0], b[2], b[1], b[3], '   <- DROPPED (broken eye)' if i == len(groups) - 1 else ''))
text = unary_union([p for gr in groups[:-1] for p in gr['p']])

# ---------- place the real wedjat ----------
# the glyph is drawn brow-up / eye-horizontal; the blade is modelled span along +X, chord along
# +Y, so rotate -90 deg exactly like fin_text() does and it reads upright on an upright fin.
eye = wedjat.placed(EYE_H, (0, 0), mirror=(FACE == 'aft'), rotate=-90)
eb = eye.bounds
station = root_x + EYE_AT * (bw - root_x)
chord = body.intersection(box(station - 0.5, -1e4, station + 0.5, 1e4))
cy = (chord.bounds[1] + chord.bounds[3]) / 2
eye = affinity.translate(eye, station - (eb[0] + eb[2]) / 2, cy - (eb[1] + eb[3]) / 2)
eb = eye.bounds
print('eye of horus: %.1f mm span x %.1f mm chord at %.0f%% span (x %.0f), chord there %.1f mm, facing %s'
      % (eb[2] - eb[0], eb[3] - eb[1], EYE_AT * 100, station, chord.bounds[3] - chord.bounds[1], FACE))

clear = body.buffer(-4.0)                            # keep 4 mm of body around every mark
spill = eye.difference(clear).area
if spill > 0.5:
    print('   WARN: %.0f mm2 of the eye is within 4 mm of the blade edge - drop --eye-h or --eye-at' % spill)
if eye.intersects(text.buffer(6.0)):
    print('   WARN: the eye is within 6 mm of the lettering')

inlay = unary_union([text, eye])
layers = [('fin_body', body, art_col), ('artwork_1', inlay, inlay_col)]

# ---------- write the EPS (same dialect make_fin_eps.py emits) ----------
allb = np.array([l[1].bounds for l in layers])
minx, miny, maxx, maxy = allb[:, 0].min(), allb[:, 1].min(), allb[:, 2].max(), allb[:, 3].max()
def ring(coords):
    return '\n'.join(['%.3f %.3f %s' % ((x - minx) * PT, (y - miny) * PT, 'm' if i == 0 else 'l')
                      for i, (x, y) in enumerate(coords)] + ['h'])
out = ['%!PS-Adobe-3.0 EPSF-3.0',
       '%%%%BoundingBox: 0 0 %d %d' % (np.ceil((maxx - minx) * PT), np.ceil((maxy - miny) * PT)),
       '%%%%HiResBoundingBox: 0 0 %.3f %.3f' % ((maxx - minx) * PT, (maxy - miny) * PT),
       '%%%%Title: %s - plan view, 1:1 (mm), real Eye of Horus' % os.path.basename(BODY),
       '%%Creator: make_fin_art.py', '%%EndComments',
       '/m {moveto} def /l {lineto} def /h {closepath} def', '0.5 setlinewidth 1 setlinejoin']
for name, g, c in layers:
    out.append('%% ---- layer: %s ----' % name)
    for p in epsfin.polys(g):
        path = ring(p.exterior.coords) + ''.join('\n' + ring(i.coords) for i in p.interiors)
        out.append('gsave newpath\n%s\n%.3f %.3f %.3f setrgbcolor eofill grestore' % (path, *c))
        if name == 'fin_body':
            out.append('gsave newpath\n%s\n0 0 0 setrgbcolor stroke grestore' % path)
out.append('showpage\n%%EOF')
open(DST, 'w').write('\n'.join(out))
print('wrote %s  %.1f x %.1f mm; fin_body:%d, artwork_1:%d'
      % (DST, maxx - minx, maxy - miny, len(epsfin.polys(body)), len(epsfin.polys(inlay))))

if '--png' in opts:
    import matplotlib; matplotlib.use('Agg')
    import matplotlib.pyplot as plt
    from matplotlib.path import Path
    from matplotlib.patches import PathPatch
    fig, ax = plt.subplots(figsize=(11, 7.5))
    for g, c in ((body, art_col), (inlay, inlay_col)):
        for p in epsfin.polys(g):
            v = list(p.exterior.coords); cc = [Path.MOVETO] + [Path.LINETO] * (len(v) - 1)
            for r in p.interiors:
                rc = list(r.coords); v += rc; cc += [Path.MOVETO] + [Path.LINETO] * (len(rc) - 1)
            ax.add_patch(PathPatch(Path(v, cc), fc=c, ec='none'))
    ax.autoscale(); ax.set_aspect('equal'); ax.set_facecolor('#9ad')
    ax.set_title('%s - top face as drawn' % os.path.basename(DST))
    png = os.path.splitext(DST)[0] + '_art.png'
    fig.savefig(png, dpi=110); print('wrote', png)
