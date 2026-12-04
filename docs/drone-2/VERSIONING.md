# VERSION STAMPING — house rule for every part design on this machine

Adopted 2026-10-26. **No part and no page leaves this folder tree without its
revision number on it.** Two revisions of the same clamp are indistinguishable
once they are off the printer or printed on paper, and that has already cost us
a bench session.

## The rule

A part design is finished when the rev appears in **all four** places:

1. **On the part** — engraved, next to the AuPt brand: `C6A BASE rev 6`.
2. **On every page** — a title block burned into the bottom of every preview /
   drawing PNG: `AuPt Industries | <project> | <view> | rev 6 | 2026-10-26`.
3. **In the document** — rev + date in the README's H1, plus a revision-history
   table listing what changed at each rev.
4. **In the source** — `REV` / `REV_DATE` at the top of the `.scad`, and in the
   exported STL filename wherever two revs could coexist on a bed.

One source of truth: `REV` in the `.scad`. The export and preview scripts read
it out of the file with a regex, so the pages can never drift from the parts.

## How to wire it into a project

**In the `.scad`** — at the top of the customizer block:

```scad
/* [Version — AuPt house rule: every part and every page carries its rev] */
REV      = 6;
REV_DATE = "2026-10-26";
```

and a `stamp()` module beside the existing `brand()`:

```scad
module stamp(code, size = 4.5) {
    linear_extrude(height = BRAND_DEPTH + 1)
        text(str(code, "  rev ", REV), size = size,
             font = "Helvetica:style=Bold", halign = "center", valign = "center");
}
```

Cut it into a flat, solid, visible face of every part — the same way `brand()` is
cut. Pick a face that stays solid in every variant of the part (not a lightening
panel), and keep it on the side that faces out when the part is fitted.

**On the pages** — after rendering, run the shared tool:

```
python ..\..\stamp_pages.py preview --rev 6 --date 2026-10-26 --project "my part"
```

It keeps the unstamped originals in `preview\.unstamped\` and records what it
stamped in `preview\.stamped.json`, so it is safe to re-run and it never stamps
a page twice. `--dark` for a dark title bar, `--height` to override the bar
height, `--force` to re-stamp after a rev bump.

`parts\tail stabalizer and battery pack\render_previews.ps1` is the reference
wiring: it reads `REV` from the `.scad`, renders every view, then stamps.

## Numbering

- One `REV` per **source file**, not per part — if any part in the file changes,
  the file's rev goes up and every part in it re-stamps. Simple, and it means a
  `rev 6` cap is guaranteed to mate with a `rev 6` base.
- Never reuse a rev number. If a rev turns out unbuildable, say so in the
  revision table (`superseded — do not print`) and move on; don't silently fix
  it in place.
- Keep the superseded geometry renderable (a `PART = "mount_rev5"` branch costs
  nothing) so an already-printed part can still be matched to a drawing.

## Projects still to retrofit

Everything under `parts\` and the `mag_boom_mount*` family at this root predates
the rule. They are not wrong, just unstamped — retrofit each one as it is next
touched, or sweep them in one pass with `stamp_pages.py` plus a `stamp()` call.
