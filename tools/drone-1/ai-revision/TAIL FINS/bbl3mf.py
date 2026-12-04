# bbl3mf.py - write a Bambu Studio / OrcaSlicer native 3MF.
#
# The old writer inside make_fin_3mf*.py emitted a bare core-spec 3MF (geometry plus a
# <basematerials> block and nothing else).  Bambu Studio ignores core-spec basematerials and,
# finding no Metadata/*.config in the archive, pops
#     "The 3mf file has invalid config, load geometry data only"
# and then flattens every component into ONE single-colour part.  That is why the fin opened
# as a plain black blade with the Eye of Horus nowhere to be seen.
#
# A Bambu-native 3MF needs, on top of the geometry:
#   3D/3dmodel.model                  production extension (p:UUID), one <object> per PART plus
#                                     one container <object> whose <components> list them
#   Metadata/model_settings.config    <part id=N> -> extruder N   <- this is what paints them
#   Metadata/project_settings.config  printer / process / filament presets, one slot per colour
#
# Peter Freedman - rev 1 - 2026-10-27
# =====================================================================

import math, os, uuid, zipfile

NS = uuid.UUID('6ba7b811-9dad-11d1-80b4-00c04fd430c8')

# /* [Machine] */  taken from BambuStudio.conf - the A2L this project prints on
PRINTER  = 'Bambu Lab A2L 0.6 nozzle'
MODEL    = 'Bambu Lab A2L'
VARIANT  = '0.6'
NOZZLE   = '0.6'
PROCESS  = '0.30mm Standard @BBL A2L 0.6 nozzle'
FILAMENT = 'Generic PETG-CF @BBL A2L'
FIL_TYPE = 'PETG'
BED      = (330.0, 320.0)


def _uid(title, tag):
    return str(uuid.uuid5(NS, '%s/%s' % (title, tag)))     # stable across re-runs


def _mesh_obj(oid, name, uid, verts, faces):
    out = ['  <object id="%d" p:UUID="%s" type="model" name="%s">\n   <mesh>\n    <vertices>\n'
           % (oid, uid, name)]
    out += ['     <vertex x="%.5f" y="%.5f" z="%.5f"/>\n' % (x, y, z) for x, y, z in verts]
    out.append('    </vertices>\n    <triangles>\n')
    out += ['     <triangle v1="%d" v2="%d" v3="%d"/>\n' % (a, b, c) for a, b, c in faces]
    out.append('    </triangles>\n   </mesh>\n  </object>\n')
    return ''.join(out)


def best_angle(pts, margin=6.0, step=0.1):
    """Spin a footprint about Z and return the angle (deg) whose axis-aligned bounding box
    leaves the most clearance on the plate.  The rev 5 blade is 335 mm across its own axes -
    wider than the 330 mm bed - and only fits turned ~19.5 deg, so this is not cosmetic."""
    best = (-1e9, 0.0)
    th = 0.0
    while th < 180.0:
        c, s = math.cos(math.radians(th)), math.sin(math.radians(th))
        rx = [x * c - y * s for x, y in pts]
        ry = [x * s + y * c for x, y in pts]
        slack = min(BED[0] - 2 * margin - (max(rx) - min(rx)),
                    BED[1] - 2 * margin - (max(ry) - min(ry)))
        if slack > best[0]:
            best = (slack, th)
        th += step
    return best[1], best[0]


def write(dst, parts, title=None, date='2026-10-27', centre=True, rotate='auto'):
    """parts: list of {name, verts, faces, colour '#RRGGBB', extruder (1-based)}.
    Part 1 is the body.  The build item carries the rotation + offset that lays the
    assembly out on the plate; the meshes stay in design coordinates.
    rotate: 'auto' = pick the angle that fits the plate best, or a number of degrees, or None."""
    title = title or os.path.splitext(os.path.basename(dst))[0]
    n = len(parts)

    xs = [v[0] for p in parts for v in p['verts']]
    ys = [v[1] for p in parts for v in p['verts']]
    th = 0.0
    if rotate == 'auto':
        th, slack = best_angle(list(zip(xs, ys)))
        print('   plate fit: rotated %.1f deg, %.1f mm clear beyond the 6 mm margin' % (th, slack))
    elif rotate:
        th = float(rotate)
    c, s = math.cos(math.radians(th)), math.sin(math.radians(th))
    rx = [x * c - y * s for x, y in zip(xs, ys)]
    ry = [x * s + y * c for x, y in zip(xs, ys)]
    dx = BED[0] / 2 - (min(rx) + max(rx)) / 2 if centre else 0.0
    dy = BED[1] / 2 - (min(ry) + max(ry)) / 2 if centre else 0.0
    if max(rx) - min(rx) + 2 > BED[0] or max(ry) - min(ry) + 2 > BED[1]:
        print('   WARNING: %.1f x %.1f mm does not fit the %gx%g plate'
              % (max(rx) - min(rx), max(ry) - min(ry), BED[0], BED[1]))
    xform = '%.6f %.6f 0 %.6f %.6f 0 0 0 1 %.6f %.6f 0' % (c, s, -s, c, dx, dy)
    cid = 100

    m = ['<?xml version="1.0" encoding="UTF-8"?>\n',
         '<model unit="millimeter" xml:lang="en-US"'
         ' xmlns="http://schemas.microsoft.com/3dmanufacturing/core/2015/02"'
         ' xmlns:p="http://schemas.microsoft.com/3dmanufacturing/production/2015/06"'
         ' requiredextensions="p">\n',
         ' <metadata name="Application">BambuStudio-01.09.05.51</metadata>\n',
         ' <metadata name="BambuStudio:3mfVersion">1</metadata>\n',
         ' <metadata name="CreationDate">%s</metadata>\n' % date,
         ' <metadata name="ModificationDate">%s</metadata>\n' % date,
         ' <metadata name="Designer">Peter Freedman / AuPt Industries</metadata>\n',
         ' <metadata name="Title">%s</metadata>\n' % title,
         ' <resources>\n']
    for i, p in enumerate(parts):
        m.append(_mesh_obj(i + 1, p['name'], _uid(title, 'part%d' % i), p['verts'], p['faces']))
    m.append('  <object id="%d" p:UUID="%s" type="model">\n   <components>\n'
             % (cid, _uid(title, 'obj')))
    m += ['    <component objectid="%d" p:UUID="%s" transform="1 0 0 0 1 0 0 0 1 0 0 0"/>\n'
          % (i + 1, _uid(title, 'comp%d' % i)) for i in range(n)]
    m.append('   </components>\n  </object>\n </resources>\n')
    m.append(' <build p:UUID="%s">\n'
             '  <item objectid="%d" p:UUID="%s" transform="%s" printable="1"/>\n'
             ' </build>\n</model>\n'
             % (_uid(title, 'build'), cid, _uid(title, 'item'), xform))

    cfg = ['<?xml version="1.0" encoding="UTF-8"?>\n<config>\n',
           '  <object id="%d">\n' % cid,
           '    <metadata key="name" value="%s"/>\n' % title,
           '    <metadata key="extruder" value="1"/>\n']
    for i, p in enumerate(parts):
        cfg += ['    <part id="%d" subtype="normal_part">\n' % (i + 1),
                '      <metadata key="name" value="%s"/>\n' % p['name'],
                '      <metadata key="matrix" value="1 0 0 0 0 1 0 0 0 0 1 0 0 0 0 1"/>\n',
                '      <metadata key="extruder" value="%d"/>\n' % p['extruder'],
                '      <mesh_stat edges_fixed="0" degenerate_facets="0" facets_removed="0"'
                ' facets_reversed="0" backwards_edges="0"/>\n',
                '    </part>\n']
    cfg += ['  </object>\n',
            '  <plate>\n',
            '    <metadata key="plater_id" value="1"/>\n',
            '    <metadata key="plater_name" value=""/>\n',
            '    <metadata key="locked" value="false"/>\n',
            '    <model_instance>\n',
            '      <metadata key="object_id" value="%d"/>\n' % cid,
            '      <metadata key="instance_id" value="0"/>\n',
            '      <metadata key="identify_id" value="84"/>\n',
            '    </model_instance>\n',
            '  </plate>\n',
            '  <assemble>\n',
            '   <assemble_item object_id="%d" instance_id="0" transform="%s" offset="0 0 0"/>\n'
            % (cid, xform),
            '  </assemble>\n</config>\n']

    ncol = max(p['extruder'] for p in parts)
    col = ['#FFFFFF'] * ncol
    for p in parts:
        col[p['extruder'] - 1] = p['colour']
    q = lambda xs: '[' + ', '.join('"%s"' % x for x in xs) + ']'
    proj = ('{\n'
            '    "from": "project",\n'
            '    "name": "project_settings",\n'
            '    "version": "01.09.05.51",\n'
            '    "printer_settings_id": "%s",\n'
            '    "printer_model": "%s",\n'
            '    "printer_variant": "%s",\n'
            '    "nozzle_diameter": %s,\n'
            '    "print_settings_id": "%s",\n'
            '    "filament_settings_id": %s,\n'
            '    "filament_type": %s,\n'
            '    "filament_colour": %s,\n'
            '    "filament_diameter": %s,\n'
            '    "filament_is_support": %s\n'
            '}\n'
            % (PRINTER, MODEL, VARIANT, q([NOZZLE]), PROCESS,
               q([FILAMENT] * ncol), q([FIL_TYPE] * ncol), q(col),
               q(['1.75'] * ncol), q(['0'] * ncol)))

    ct = ('<?xml version="1.0" encoding="UTF-8"?>\n'
          '<Types xmlns="http://schemas.openxmlformats.org/package/2006/content-types">\n'
          ' <Default Extension="rels" ContentType="application/vnd.openxmlformats-package.relationships+xml"/>\n'
          ' <Default Extension="model" ContentType="application/vnd.ms-package.3dmanufacturing-3dmodel+xml"/>\n'
          ' <Default Extension="png" ContentType="image/png"/>\n'
          '</Types>\n')
    rels = ('<?xml version="1.0" encoding="UTF-8"?>\n'
            '<Relationships xmlns="http://schemas.openxmlformats.org/package/2006/relationships">\n'
            ' <Relationship Target="/3D/3dmodel.model" Id="rel-1"'
            ' Type="http://schemas.microsoft.com/3dmanufacturing/2013/01/3dmodel"/>\n'
            '</Relationships>\n')

    with zipfile.ZipFile(dst, 'w', zipfile.ZIP_DEFLATED) as z:
        z.writestr('[Content_Types].xml', ct)
        z.writestr('_rels/.rels', rels)
        z.writestr('3D/3dmodel.model', ''.join(m))
        z.writestr('Metadata/model_settings.config', ''.join(cfg))
        z.writestr('Metadata/project_settings.config', proj)
    print('wrote %s  %d bytes  %d part(s), %d filament slot(s), %.1f x %.1f mm on the %gx%g bed at %.1f deg'
          % (dst, os.path.getsize(dst), n, ncol,
             max(rx) - min(rx), max(ry) - min(ry), BED[0], BED[1], th))
