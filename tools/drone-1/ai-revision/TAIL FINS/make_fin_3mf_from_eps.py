# make_fin_3mf_from_eps.py - turn a designed plan-view EPS back into a multi-colour 3MF.
#
#   python make_fin_3mf_from_eps.py in.eps [out.3mf] [--body body.stl] [--thick 4] [--raised 0.6] [--png]
#
#   * Reads the plain EPS from make_fin_eps.py OR an Illustrator-saved EPS (AGM operators,
#     cmyk/rgb colours, LIVE TEXT with embedded Type 1 fonts - no need to outline it).
#   * Fills are composited in paint order (nonzero / even-odd honoured) and grouped by colour:
#     the largest colour region is the BODY, every other colour is an inlay component.
#   * --body body.stl : use the real 3D body (bullnose LE, bolt holes ...) - the EPS outline is
#     registered onto it via the root tab and the inlays are boolean-cut through it.
#     Without --body the EPS body outline is simply extruded THICK mm.
#   * --raised H : inlays stand H mm proud of the top face (single extruder, M600 at Z = THICK).
#   * --two-sided D : instead of cutting THROUGH (stencil, mirrored on the back), pocket the art D mm
#     into the TOP face as drawn and D mm into the BOTTOM face MIRRORED (about the art's own
#     chord-wise centre line), solid core between -> reads correctly from BOTH sides of the fin.
#   * Output: ONE Bambu-native 3MF object, one PART per colour, each part pinned to its own
#     extruder via Metadata/model_settings.config (see bbl3mf.py) so Bambu Studio opens it
#     already painted instead of warning "invalid config, load geometry data only".
import sys, os
import numpy as np, trimesh
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import epsfin, bbl3mf
from shapely import affinity

args = [a for a in sys.argv[1:] if not a.startswith('--') and (sys.argv[sys.argv.index(a) - 1] not in ('--body', '--thick', '--raised', '--two-sided'))]
def opt(name, default, conv=float):
    return conv(sys.argv[sys.argv.index(name) + 1]) if name in sys.argv else default
THICK = opt('--thick', 4.0); RAISED = opt('--raised', 0.0); BODY = opt('--body', None, str); TWO = opt('--two-sided', 0.0)
src = args[0]
dst = args[1] if len(args) > 1 else os.path.splitext(src)[0] + '_from_eps.3mf'

fills = epsfin.parse_eps(src)
if not fills: sys.exit('no filled paths found in EPS')
regions = epsfin.composite(fills)
body_col, body_2d, inlays = epsfin.split_body(regions)
print('colours found (RGB 0-1, area mm2):')
for k in [body_col] + list(inlays): print('   ', k, f'{regions[k].area:.0f}', '<- BODY' if k == body_col else '<- inlay')

def mirrored(g, tol=1.0):
    """mirror the artwork across the span axis so it reads correctly from the other face, but keep
    every element in place: pieces that overlap in span (X) form one line (a word / a logo) and each
    line is mirrored about its OWN chord-wise (Y) centre."""
    from shapely.ops import unary_union
    parts = sorted(epsfin.polys(g), key=lambda p: p.bounds[0])
    groups = []
    for p in parts:
        x0, x1 = p.bounds[0], p.bounds[2]
        for grp in groups:
            if x0 <= grp['x1'] + tol and x1 >= grp['x0'] - tol:
                grp['p'].append(p); grp['x0'] = min(grp['x0'], x0); grp['x1'] = max(grp['x1'], x1); break
        else: groups.append({'p': [p], 'x0': x0, 'x1': x1})
    out = []
    for grp in groups:
        u = unary_union(grp['p']); b = u.bounds
        out.append(affinity.scale(u, 1, -1, origin=(0, (b[1] + b[3]) / 2)))
    print(f'   mirrored {len(groups)} artwork line(s)/element(s) in place for the bottom face')
    return unary_union(out)

def extrude(g, h, z0=0.0):
    ms = [trimesh.creation.extrude_polygon(p.buffer(0), h) for p in epsfin.polys(g) if p.area > 0.01]
    m = trimesh.util.concatenate(ms); m.apply_translation([0, 0, z0]); return m

if BODY:
    body_mesh = trimesh.load(BODY)
    if isinstance(body_mesh, trimesh.Scene): body_mesh = max(body_mesh.geometry.values(), key=lambda g: g.volume)
    outline = epsfin.outline_of_mesh(body_mesh)
    M, score = epsfin.register(body_2d, outline)
    print(f'EPS outline registered on {os.path.basename(BODY)} (overlap {score:.0%})')
    inlays = {k: affinity.affine_transform(v, M) for k, v in inlays.items()}
    z0, zt = body_mesh.bounds[0][2], body_mesh.bounds[1][2]
    THICK = zt - z0
    if TWO > 0:
        assert 2 * TWO < THICK, '--two-sided depth must leave a solid core'
        cutters = {k: trimesh.util.concatenate([extrude(v, TWO + 1, zt - TWO), extrude(mirrored(v), TWO + 1, z0 - 1)])
                   for k, v in inlays.items()}
        print(f'two-sided inlay: {TWO} mm pockets top (as drawn) and bottom (mirrored), {THICK - 2*TWO:.1f} mm core')
    else:
        cutters = {k: extrude(v, THICK + 2, z0 - 1) for k, v in inlays.items()}
    body_out = body_mesh
    for k, c in cutters.items():
        body_out = trimesh.boolean.difference([body_out, c], engine='manifold')
    inlay_meshes = {}
    for k, c in cutters.items():
        m = trimesh.boolean.intersection([body_mesh, c], engine='manifold')   # clip to the body
        if RAISED > 0:
            m = trimesh.boolean.union([m, extrude(inlays[k].intersection(outline), RAISED, zt - 0.01)], engine='manifold')
        inlay_meshes[k] = m
else:
    minx, miny = body_2d.bounds[0], body_2d.bounds[1]
    body_2d = affinity.translate(body_2d, -minx, -miny)
    inlays = {k: affinity.translate(v, -minx, -miny) for k, v in inlays.items()}
    if TWO > 0:
        inlay_meshes = {k: trimesh.util.concatenate([extrude(v, TWO, THICK - TWO), extrude(mirrored(v), TWO, 0)]) for k, v in inlays.items()}
        body_out = extrude(body_2d, THICK)
        for k, v in inlays.items():
            body_out = trimesh.boolean.difference([body_out, extrude(v, TWO + 1, THICK - TWO), extrude(mirrored(v), TWO + 1, -1)], engine='manifold')
    else:
        body_out = extrude(body_2d, THICK)
        inlay_meshes = {k: extrude(v, THICK + RAISED) for k, v in inlays.items()}

meshes = [('fin_body', body_col, body_out)] + [(f'inlay_{i+1}', k, m) for i, (k, m) in enumerate(inlay_meshes.items())]

def hexcol(c): return '#%02X%02X%02X' % tuple(int(round(v * 255)) for v in c)
title = os.path.splitext(os.path.basename(dst))[0]
spec = []
for idx, (name, c, m) in enumerate(meshes):
    print(f'{name}: {len(m.vertices)} verts {len(m.faces)} tris watertight={m.is_watertight} vol={m.volume:.0f} mm3 colour={hexcol(c)} -> extruder {idx+1}')
    spec.append(dict(name=name, verts=m.vertices, faces=m.faces, colour=hexcol(c), extruder=idx + 1))
bbl3mf.write(dst, spec, title=title)
allb = np.array([m.bounds for _, _, m in meshes])
print('footprint', np.round(allb[:, 1, :2].max(0) - allb[:, 0, :2].min(0), 1), 'mm')

if '--png' in sys.argv:
    import matplotlib; matplotlib.use('Agg'); import matplotlib.pyplot as plt
    from matplotlib.path import Path; from matplotlib.patches import PathPatch
    zlo, zhi = allb[:, 0, 2].min(), allb[:, 1, 2].max()
    fig, axs = plt.subplots(2, 1, figsize=(9, 12))
    for ax, (z, lab) in zip(axs, [(zhi - 0.1, 'TOP face (as drawn)'), (zlo + 0.1, 'BOTTOM face, seen from below (flipped about the span axis)')]):
        ax.set_facecolor('#9ad')
        for name, c, m in meshes:
            g = epsfin.outline_of_mesh(m, z=z)
            for p in epsfin.polys(g):
                verts = list(p.exterior.coords); codes = [Path.MOVETO] + [Path.LINETO] * (len(verts) - 1)
                for r in p.interiors:
                    rc = list(r.coords); verts += rc; codes += [Path.MOVETO] + [Path.LINETO] * (len(rc) - 1)
                ax.add_patch(PathPatch(Path(verts, codes), fc=c, ec='k', lw=0.3))
        ax.autoscale(); ax.set_aspect('equal'); ax.set_title(f'{title} - {lab}')
        if z == zlo + 0.1: ax.invert_yaxis()     # look at the bottom face from below
    png = os.path.splitext(dst)[0] + '_plan.png'; fig.savefig(png, dpi=100); print('wrote', png)
