# bambu3mf.py - write a multi-colour 3MF in the layout Bambu Studio 2.8 itself saves: ONE object, one part per
# colour, part N on filament slot N, as a full project (printer / process / filament presets for the A2L 0.6 nozzle).
#
# Why this layout: a plain core-spec 3MF (basematerials) opens single-colour in Bambu Studio, and a "project" 3MF with
# a trimmed project_settings.config crashes it (verified with the bambu-studio.exe CLI, 2026-11-04).  What works:
#   * meshes in 3D/Objects/object_1.model, components + build item in 3D/3dmodel.model
#   * Metadata/model_settings.config with <part id=N ...><metadata key="extruder" value=N/>
#   * Metadata/project_settings.config = the COMPLETE settings block (bambu_project_settings_A2L.json, saved from a
#     genuine Bambu Studio 2.8.3 A2L project) with the per-filament lists widened to the number of parts.
# Verified by round-tripping through `bambu-studio.exe --export-3mf` and reading the thumbnail it rendered.
import zipfile, uuid, datetime, json, os
import numpy as np

HERE = os.path.dirname(os.path.abspath(__file__))
TEMPLATE = os.path.join(HERE, 'bambu_project_settings_A2L.json')
APP = 'BambuStudio-02.08.04.57'
PLATE_CENTRE = (165.0, 160.0)      # A2L bed 330 x 320

# filament presets (settings id, Bambu filament id, type) - the A2L system presets
FIL_PETG_CF = ('Generic PETG-CF @BBL A2L', 'GFG98', 'PETG-CF')
FIL_PETG    = ('Generic PETG @BBL A2L',    'GFG99', 'PETG')

HDR = ('<?xml version="1.0" encoding="UTF-8"?>\n'
       '<model unit="millimeter" xml:lang="en-US" xmlns="http://schemas.microsoft.com/3dmanufacturing/core/2015/02" '
       'xmlns:BambuStudio="http://schemas.bambulab.com/package/2021" '
       'xmlns:p="http://schemas.microsoft.com/3dmanufacturing/production/2015/06" requiredextensions="p">\n')


def _u(*k):
    return str(uuid.uuid5(uuid.NAMESPACE_URL, 'aupt-bbs/' + '/'.join(map(str, k))))


def project_settings(colours, filaments, infill='25%', pattern='gyroid'):
    g = json.load(open(TEMPLATE, encoding='utf-8'))
    n = len(colours)
    for k, v in list(g.items()):                       # widen every per-filament list to n slots
        if k.startswith('filament_') and isinstance(v, list) and len(v) == 1:
            g[k] = v * n
    g['filament_colour'] = [c[:7].upper() for c in colours]
    g['filament_settings_id'] = [f[0] for f in filaments]
    g['filament_ids'] = [f[1] for f in filaments]
    g['filament_type'] = [f[2] for f in filaments]
    g['version'] = APP.split('-')[1]
    g['sparse_infill_density'] = infill; g['sparse_infill_pattern'] = pattern     # blades: 25 % gyroid (README)
    return g


def write(dst, title, parts, filaments=None, designer='Peter Freedman / AuPt Industries'):
    """parts: [(name, verts (N,3), faces (M,3), '#RRGGBB'), ...]  ->  part i prints with filament slot i+1.
    filaments: one (settings_id, filament_id, type) per part; default = PETG-CF for part 1, PETG for the rest."""
    n = len(parts); OID = n + 1
    filaments = filaments or [FIL_PETG_CF] + [FIL_PETG] * (n - 1)
    colours = [p[3] for p in parts]
    today = datetime.date.today().isoformat()
    allv = np.vstack([np.asarray(v, dtype=float) for _, v, _, _ in parts]); lo, hi = allv.min(0), allv.max(0)
    off = (PLATE_CENTRE[0] - (lo[0] + hi[0]) / 2, PLATE_CENTRE[1] - (lo[1] + hi[1]) / 2, -lo[2])
    T = f'1 0 0 0 1 0 0 0 1 {off[0]:.6f} {off[1]:.6f} {off[2]:.6f}'

    # ---- 3D/Objects/object_1.model : one mesh object per part ----
    ob = [HDR, ' <metadata name="BambuStudio:3mfVersion">1</metadata>\n <resources>\n']
    for i, (name, v, f, _) in enumerate(parts):
        ob.append(f'  <object id="{i + 1}" p:UUID="{_u(title, "sub", i + 1)}" type="model">\n   <mesh>\n    <vertices>\n')
        ob += [f'     <vertex x="{x:.5f}" y="{y:.5f}" z="{z:.5f}"/>\n' for x, y, z in np.asarray(v, dtype=float)]
        ob.append('    </vertices>\n    <triangles>\n')
        ob += [f'     <triangle v1="{a}" v2="{b}" v3="{c}"/>\n' for a, b, c in np.asarray(f)]
        ob.append('    </triangles>\n   </mesh>\n  </object>\n')
    ob.append(' </resources>\n <build/>\n</model>\n')

    # ---- 3D/3dmodel.model : the assembled object + build item ----
    mm = [HDR, f' <metadata name="Application">{APP}</metadata>\n <metadata name="BambuStudio:3mfVersion">1</metadata>\n',
          ' <metadata name="Copyright"></metadata>\n', f' <metadata name="CreationDate">{today}</metadata>\n',
          f' <metadata name="Description"></metadata>\n <metadata name="Designer">{designer}</metadata>\n',
          ' <metadata name="DesignerCover"></metadata>\n <metadata name="DesignerUserId"></metadata>\n <metadata name="License"></metadata>\n',
          f' <metadata name="ModificationDate">{today}</metadata>\n <metadata name="Origin"></metadata>\n <metadata name="ProfileCover"></metadata>\n',
          f' <metadata name="ProfileDescription"></metadata>\n <metadata name="ProfileTitle"></metadata>\n <metadata name="Title">{title}</metadata>\n',
          ' <resources>\n', f'  <object id="{OID}" p:UUID="{_u(title, "obj", OID)}" type="model">\n   <components>\n']
    mm += [f'    <component p:path="/3D/Objects/object_1.model" objectid="{i + 1}" p:UUID="{_u(title, "comp", i + 1)}" '
           'transform="1 0 0 0 1 0 0 0 1 0 0 0"/>\n' for i in range(n)]
    mm.append(f'   </components>\n  </object>\n </resources>\n <build p:UUID="{_u(title, "build")}">\n')
    mm.append(f'  <item objectid="{OID}" p:UUID="{_u(title, "item")}" transform="{T}" printable="1"/>\n </build>\n</model>\n')

    # ---- Metadata/model_settings.config : part -> filament slot ----
    fc = sum(len(f) for _, _, f, _ in parts)
    cfg = ['<?xml version="1.0" encoding="UTF-8"?>\n<config>\n', f'  <object id="{OID}">\n',
           f'    <metadata key="name" value="{title}"/>\n    <metadata key="extruder" value="1"/>\n    <metadata face_count="{fc}"/>\n']
    for i, (name, v, f, _) in enumerate(parts):
        cfg.append(f'    <part id="{i + 1}" subtype="normal_part" uuid="{_u(title, "partuuid", i + 1)}">\n'
                   f'      <metadata key="name" value="{name}"/>\n'
                   '      <metadata key="matrix" value="1 0 0 0 0 1 0 0 0 0 1 0 0 0 0 1"/>\n'
                   f'      <metadata key="source_file" value="{title}.3mf"/>\n'
                   f'      <metadata key="source_object_id" value="0"/>\n      <metadata key="source_volume_id" value="{i}"/>\n'
                   '      <metadata key="source_offset_x" value="0"/>\n      <metadata key="source_offset_y" value="0"/>\n'
                   '      <metadata key="source_offset_z" value="0"/>\n'
                   f'      <metadata key="extruder" value="{i + 1}"/>\n'
                   f'      <mesh_stat face_count="{len(f)}" edges_fixed="0" degenerate_facets="0" facets_removed="0" '
                   'facets_reversed="0" backwards_edges="0"/>\n    </part>\n')
    cfg.append('  </object>\n  <plate>\n    <metadata key="plater_id" value="1"/>\n    <metadata key="plater_name" value=""/>\n'
               '    <metadata key="locked" value="false"/>\n    <metadata key="filament_map_mode" value="Auto For Flush"/>\n'
               f'    <metadata key="filament_maps" value="{" ".join(["1"] * n)}"/>\n'
               f'    <metadata key="filament_volume_maps" value="{" ".join(["0"] * n)}"/>\n'
               f'    <model_instance>\n      <metadata key="object_id" value="{OID}"/>\n      <metadata key="instance_id" value="0"/>\n'
               '      <metadata key="identify_id" value="84"/>\n    </model_instance>\n  </plate>\n  <assemble>\n'
               f'   <assemble_item object_id="{OID}" instance_id="0" transform="{T}" offset="0 0 0" />\n')
    cfg += [f'   <assemble_item object_id="{OID}" volume_id="{i}" transform="1 0 0 0 1 0 0 0 1 0 0 0" />\n' for i in range(n)]
    cfg.append('  </assemble>\n</config>\n')

    # ---- the small files ----
    rels = ('<?xml version="1.0" encoding="UTF-8"?>\n'
            '<Relationships xmlns="http://schemas.openxmlformats.org/package/2006/relationships">\n'
            ' <Relationship Target="/3D/3dmodel.model" Id="rel-1" Type="http://schemas.microsoft.com/3dmanufacturing/2013/01/3dmodel"/>\n'
            '</Relationships>\n')
    mrels = ('<?xml version="1.0" encoding="UTF-8"?>\n'
             '<Relationships xmlns="http://schemas.openxmlformats.org/package/2006/relationships">\n'
             ' <Relationship Target="/3D/Objects/object_1.model" Id="rel-1" Type="http://schemas.microsoft.com/3dmanufacturing/2013/01/3dmodel"/>\n'
             '</Relationships>\n')
    ct = ('<?xml version="1.0" encoding="UTF-8"?>\n'
          '<Types xmlns="http://schemas.openxmlformats.org/package/2006/content-types">\n'
          ' <Default Extension="rels" ContentType="application/vnd.openxmlformats-package.relationships+xml"/>\n'
          ' <Default Extension="model" ContentType="application/vnd.ms-package.3dmanufacturing-3dmodel+xml"/>\n'
          ' <Default Extension="png" ContentType="image/png"/>\n <Default Extension="gcode" ContentType="text/x.gcode"/>\n</Types>\n')
    sinfo = ('<?xml version="1.0" encoding="UTF-8"?>\n<config>\n  <header>\n    <header_item key="X-BBL-Client-Type" value="slicer"/>\n'
             f'    <header_item key="X-BBL-Client-Version" value="{APP.split("-")[1]}"/>\n  </header>\n</config>\n')
    bb = [float(lo[0] + off[0]), float(lo[1] + off[1]), float(hi[0] + off[0]), float(hi[1] + off[1])]
    pj = {"bbox_all": bb, "bbox_objects": [{"area": float((hi[0] - lo[0]) * (hi[1] - lo[1])), "bbox": bb, "id": 124,
          "layer_height": 0.3, "name": title}], "bed_type": "textured_plate", "filament_colors": [], "filament_ids": [],
          "first_extruder": 0, "first_layer_time": 0.0, "is_seq_print": False, "nozzle_diameter": 0.6, "version": 2}

    with zipfile.ZipFile(dst, 'w', zipfile.ZIP_DEFLATED) as z:
        z.writestr('[Content_Types].xml', ct); z.writestr('_rels/.rels', rels)
        z.writestr('3D/3dmodel.model', ''.join(mm)); z.writestr('3D/_rels/3dmodel.model.rels', mrels)
        z.writestr('3D/Objects/object_1.model', ''.join(ob))
        z.writestr('Metadata/model_settings.config', ''.join(cfg)); z.writestr('Metadata/slice_info.config', sinfo)
        z.writestr('Metadata/plate_1.json', json.dumps(pj))
        z.writestr('Metadata/project_settings.config', json.dumps(project_settings(colours, filaments), indent=4) + '\n')
    print('wrote', dst, os.path.getsize(dst), 'bytes (Bambu Studio 2.8 project: '
          + ', '.join(f'filament {i + 1} = {p[0]} {p[3][:7]} {filaments[i][2]}' for i, p in enumerate(parts)) + ')')
