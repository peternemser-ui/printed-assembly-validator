# make_fin_eps.py - plan-view EPS of a fin blade for artwork design in Illustrator.
#
#   python make_fin_eps.py body.stl|body.3mf [-o out.eps] [--art artwork.eps] [--art-scale K]
#
#   * Slices the body at mid-thickness -> 1:1 vector outline (1 pt = 1/72 in, mm true size).
#   * --art old.eps : transplants the inlay artwork (every non-body colour) from an earlier
#     EPS (plain or Illustrator-saved, live text OK) onto the new outline, registered on the
#     44 mm root tab, so a redesigned blade keeps its logo / text in the same place.
#   * --art-scale K : registration is rigid (the tab never changes size), so art transplanted
#     onto a BIGGER blade keeps its old absolute size and bunches up near the root.  K scales
#     the art about the tab centre - pass the same factor the planform grew by (rev 4 -> rev 5
#     = 1.23) to keep the design proportional.
#   * Output layers: fin_body (white fill, black 0.5 pt stroke) then one layer per artwork colour.
#   Round-trip: design in Illustrator -> save EPS -> python make_fin_3mf_from_eps.py out.eps --body body.stl
import sys, os
import numpy as np, trimesh
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import epsfin
from shapely import affinity

args = [a for a in sys.argv[1:] if not a.startswith('--') and a != '-o']
opts = sys.argv[1:]
src = args[0] if args else os.path.join(os.path.dirname(__file__), 'stl', 'fin_blade_std_plain.stl')
dst = opts[opts.index('-o') + 1] if '-o' in opts else os.path.splitext(src)[0] + '.eps'
art = opts[opts.index('--art') + 1] if '--art' in opts else None
art_scale = float(opts[opts.index('--art-scale') + 1]) if '--art-scale' in opts else 1.0
PT = 72 / 25.4

scene = trimesh.load(src)
geoms = list(scene.geometry.values()) if isinstance(scene, trimesh.Scene) else [scene]
body_mesh = max(geoms, key=lambda g: g.volume)
body = epsfin.outline_of_mesh(body_mesh)
layers = [('fin_body', body, (1, 1, 1))]
# a 3MF/scene with extra meshes: those are inlays already (colour from metadata is lost -> red)
for g in geoms:
    if g is not body_mesh:
        layers.append(('inlay', epsfin.outline_of_mesh(g), (0.816, 0.008, 0.106)))
if art:
    fills = epsfin.parse_eps(art)
    art_col, art_body, inlays = epsfin.split_body(epsfin.composite(fills))
    layers[0] = ('fin_body', body, art_col)          # keep the artwork's body colour (inlays may be white)
    M, score = epsfin.register(art_body, body)
    print(f'artwork registered on the root tab (outline overlap {score:.0%} - lower is normal when the planform changed)')
    tab_c = epsfin.find_tab(body)[0]
    if art_scale != 1.0:
        print(f'artwork scaled {art_scale:g}x about the tab centre ({tab_c[0]:.1f}, {tab_c[1]:.1f})')
    for n, (c, g) in enumerate(inlays.items()):
        g2 = affinity.affine_transform(g, M)
        if art_scale != 1.0:
            g2 = affinity.scale(g2, art_scale, art_scale, origin=(tab_c[0], tab_c[1]))
        lost = g2.difference(body).area
        if lost > 0.5: print(f'WARN: {lost:.0f} mm2 of artwork colour {c} falls outside the new outline')
        layers.append((f'artwork_{n+1}', g2, c))

allb = np.array([l[1].bounds for l in layers])
minx, miny, maxx, maxy = allb[:, 0].min(), allb[:, 1].min(), allb[:, 2].max(), allb[:, 3].max()
def ring(coords):
    s = [f'{(x-minx)*PT:.3f} {(y-miny)*PT:.3f} {"m" if i == 0 else "l"}' for i, (x, y) in enumerate(coords)]
    return '\n'.join(s + ['h'])
out = ['%!PS-Adobe-3.0 EPSF-3.0',
 f'%%BoundingBox: 0 0 {int(np.ceil((maxx-minx)*PT))} {int(np.ceil((maxy-miny)*PT))}',
 f'%%HiResBoundingBox: 0 0 {(maxx-minx)*PT:.3f} {(maxy-miny)*PT:.3f}',
 f'%%Title: {os.path.basename(src)} - plan view, 1:1 (mm)', '%%Creator: make_fin_eps.py', '%%EndComments',
 '/m {moveto} def /l {lineto} def /h {closepath} def', '0.5 setlinewidth 1 setlinejoin']
for name, g, c in layers:
    out.append(f'% ---- layer: {name} ----')
    for p in epsfin.polys(g):
        path = ring(p.exterior.coords) + ''.join('\n' + ring(i.coords) for i in p.interiors)
        out.append(f'gsave newpath\n{path}\n{c[0]:.3f} {c[1]:.3f} {c[2]:.3f} setrgbcolor eofill grestore')
        if name == 'fin_body':
            out.append(f'gsave newpath\n{path}\n0 0 0 setrgbcolor stroke grestore')
out.append('showpage\n%%EOF')
open(dst, 'w').write('\n'.join(out))
print('wrote', dst, f'size {maxx-minx:.1f} x {maxy-miny:.1f} mm;', ', '.join(f'{n}:{len(epsfin.polys(g))}' for n, g, _ in layers))
