# wedjat.py - a real Eye of Horus as shapely geometry.
#
# The glyph that came through the old Illustrator EPS was not a wedjat: the parse left a
# vertical almond, a loose spiral and a stray stroke with no brow and no tail in the right
# places.  This pulls the genuine hieroglyph instead - U+13080 EGYPTIAN HIEROGLYPH D010,
# the Eye of Horus - out of Segoe UI Historic (ships with Windows 10/11) and hands back
# clean closed outlines: brow, almond eye, pupil, teardrop and spiral tail.
#
# AuPt Industries LLC - rev 1 - 2026-10-27
# =====================================================================

import os
import numpy as np
from fontTools.ttLib import TTFont
from fontTools.pens.recordingPen import RecordingPen
from shapely.geometry import Polygon
from shapely.ops import unary_union
from shapely import affinity

FONT = r'C:\Windows\Fonts\seguihis.ttf'      # Segoe UI Historic
EYE_OF_HORUS = 0x13080                       # EGYPTIAN HIEROGLYPH D010
CURVE_N = 16                                 # segments per Bezier


def _quad(p0, p1, p2, n=CURVE_N):
    t = np.linspace(0, 1, n)[1:, None]
    p0, p1, p2 = map(np.array, (p0, p1, p2))
    return [tuple(v) for v in (1 - t) ** 2 * p0 + 2 * (1 - t) * t * p1 + t ** 2 * p2]


def _cubic(p0, p1, p2, p3, n=CURVE_N):
    t = np.linspace(0, 1, n)[1:, None]
    p0, p1, p2, p3 = map(np.array, (p0, p1, p2, p3))
    return [tuple(v) for v in ((1 - t) ** 3 * p0 + 3 * (1 - t) ** 2 * t * p1
                               + 3 * (1 - t) * t ** 2 * p2 + t ** 3 * p3)]


def glyph(cp=EYE_OF_HORUS, font=FONT):
    """Closed contours of one codepoint, in font units, even-odd resolved."""
    if not os.path.exists(font):
        raise SystemExit('%s not found - install Segoe UI Historic or point wedjat.FONT at a '
                         'font covering U+13080' % font)
    f = TTFont(font)
    gset = f.getGlyphSet()
    name = f.getBestCmap().get(cp)
    if name is None:
        raise SystemExit('%s has no glyph for U+%04X' % (os.path.basename(font), cp))
    pen = RecordingPen()
    gset[name].draw(pen)
    rings, cur, pt = [], [], (0, 0)
    for op, a in pen.value:
        if op == 'moveTo':
            cur, pt = [a[0]], a[0]
        elif op == 'lineTo':
            cur.append(a[0]); pt = a[0]
        elif op == 'qCurveTo':                       # TrueType: implied on-curve midpoints
            offs, on, prev = list(a[:-1]), a[-1], pt
            for i, c in enumerate(offs):
                nxt = offs[i + 1] if i + 1 < len(offs) else on
                if i + 1 < len(offs):
                    nxt = ((c[0] + nxt[0]) / 2, (c[1] + nxt[1]) / 2)
                cur += _quad(prev, c, nxt); prev = nxt
            pt = on
        elif op == 'curveTo':
            cur += _cubic(pt, *a); pt = a[-1]
        elif op in ('closePath', 'endPath'):
            if len(cur) > 2:
                rings.append(Polygon(cur).buffer(0))
            cur = []
    rings.sort(key=lambda p: -p.area)                # largest is the outline, rest are counters
    out = rings[0]
    for r in rings[1:]:
        out = out.symmetric_difference(r)
    return out


def placed(height, centre, mirror=False, rotate=0.0, cp=EYE_OF_HORUS, font=FONT):
    """The eye scaled to `height` mm tall, centred on `centre`, optionally mirrored in X
    (so it reads the same way on the opposite face) and rotated CCW by `rotate` degrees."""
    g = glyph(cp, font)
    b = g.bounds
    k = height / (b[3] - b[1])
    g = affinity.scale(g, k, k, origin=(0, 0))
    if mirror:
        g = affinity.scale(g, -1, 1, origin='centroid')
    if rotate:
        g = affinity.rotate(g, rotate, origin='centroid')
    b = g.bounds
    return affinity.translate(g, centre[0] - (b[0] + b[2]) / 2, centre[1] - (b[1] + b[3]) / 2)


def size(height, cp=EYE_OF_HORUS, font=FONT):
    """(width, height) in mm for a given height."""
    b = glyph(cp, font).bounds
    return ((b[2] - b[0]) / (b[3] - b[1]) * height, height)


if __name__ == '__main__':
    g = glyph()
    b = g.bounds
    print('U+%04X  %d contour group(s)  aspect %.3f : 1 (w:h)  area ratio %.3f'
          % (EYE_OF_HORUS, len(g.geoms) if hasattr(g, 'geoms') else 1,
             (b[2] - b[0]) / (b[3] - b[1]), g.area / ((b[2] - b[0]) * (b[3] - b[1]))))
    print('at 70 mm tall -> %.1f x %.1f mm' % size(70))
