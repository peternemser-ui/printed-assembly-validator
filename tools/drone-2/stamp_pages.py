#!/usr/bin/env python
"""
stamp_pages.py — AuPt Industries house rule: EVERY page of a part design
carries its revision number.

Burns a title block along the bottom edge of every PNG it is given:

    AuPt Industries  |  <project>  |  <view>  |  rev N  |  <date>

A page with no rev on it is indistinguishable from an earlier rev once it is
printed, mailed or dropped in a folder, which is exactly the mistake this
exists to stop.  Run it after every preview render; it is idempotent (an
already-stamped PNG is detected by its sidecar marker and re-stamped from the
original, never stamped twice).

Usage
    python stamp_pages.py <dir-or-file> --rev 6 --project "tail fin concepts"
    python stamp_pages.py preview --rev 6 --project "tail fin" --date 2026-10-26
    python stamp_pages.py preview --rev 6 --project "tail fin" --view-from-name

Options
    --rev N             revision number (required)
    --project TEXT      project name for the middle field (required)
    --date YYYY-MM-DD   defaults to today
    --view-from-name    use each file's stem as the <view> field (default on)
    --no-view           omit the <view> field
    --brand TEXT        defaults to "AuPt Industries"
    --height PX         title block height; default = 4% of image height, min 22
    --dark              light text on a dark bar (default: dark on light)
    --force             re-stamp even if the marker says it is already current
"""

import argparse
import datetime
import json
import os
import sys

from PIL import Image, ImageDraw, ImageFont

MARKER = ".stamped.json"          # per-directory record of what was stamped
ORIG_DIR = ".unstamped"           # originals are kept here so re-stamping is clean
FONTS = [
    r"C:\Windows\Fonts\arialbd.ttf",
    r"C:\Windows\Fonts\segoeuib.ttf",
    r"C:\Windows\Fonts\consolab.ttf",
    r"C:\Windows\Fonts\DejaVuSans-Bold.ttf",
]


def load_font(px):
    for path in FONTS:
        if os.path.exists(path):
            try:
                return ImageFont.truetype(path, px)
            except OSError:
                pass
    return ImageFont.load_default()


def title_text(brand, project, view, rev, date):
    fields = [brand, project]
    if view:
        fields.append(view)
    fields.append("rev %s" % rev)
    fields.append(date)
    return "   |   ".join(f for f in fields if f)


def stamp(path, orig_path, brand, project, view, rev, date, bar_h, dark):
    im = Image.open(orig_path).convert("RGB")
    w, h = im.size
    bh = bar_h if bar_h else max(22, int(round(h * 0.04)))
    out = Image.new("RGB", (w, h + bh), (24, 24, 26) if dark else (248, 248, 246))
    out.paste(im, (0, 0))
    d = ImageDraw.Draw(out)

    rule = (70, 70, 74) if dark else (170, 170, 168)
    d.line([(0, h), (w, h)], fill=rule, width=1)

    fg = (236, 236, 232) if dark else (28, 28, 30)
    px = max(10, int(bh * 0.46))
    font = load_font(px)
    text = title_text(brand, project, view, rev, date)
    # shrink to fit the width rather than clip the rev off the end
    while px > 8:
        font = load_font(px)
        if d.textlength(text, font=font) <= w - 2 * px:
            break
        px -= 1
    tw = d.textlength(text, font=font)
    d.text(((w - tw) / 2, h + (bh - px * 1.25) / 2), text, font=font, fill=fg)
    out.save(path)
    return bh


def main():
    ap = argparse.ArgumentParser(description=__doc__,
                                 formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("target", help="PNG file, or a directory of PNGs")
    ap.add_argument("--rev", required=True)
    ap.add_argument("--project", required=True)
    ap.add_argument("--date", default=datetime.date.today().isoformat())
    ap.add_argument("--brand", default="AuPt Industries")
    ap.add_argument("--no-view", action="store_true")
    ap.add_argument("--view-from-name", action="store_true", default=True)
    ap.add_argument("--height", type=int, default=0)
    ap.add_argument("--dark", action="store_true")
    ap.add_argument("--force", action="store_true")
    a = ap.parse_args()

    if os.path.isdir(a.target):
        root = a.target
        names = sorted(f for f in os.listdir(root) if f.lower().endswith(".png"))
    else:
        root = os.path.dirname(a.target) or "."
        names = [os.path.basename(a.target)]
    if not names:
        print("no PNGs in %s" % a.target)
        return 0

    orig_root = os.path.join(root, ORIG_DIR)
    os.makedirs(orig_root, exist_ok=True)
    mpath = os.path.join(root, MARKER)
    state = {}
    if os.path.exists(mpath):
        try:
            state = json.load(open(mpath))
        except ValueError:
            state = {}

    key = "%s|%s|%s|%s" % (a.brand, a.project, a.rev, a.date)
    done = 0
    for name in names:
        path = os.path.join(root, name)
        orig = os.path.join(orig_root, name)
        # first time we see a file, its current content IS the unstamped original
        if not os.path.exists(orig) or os.path.getmtime(path) > os.path.getmtime(orig):
            if name not in state or os.path.getmtime(path) > state.get("_mtimes", {}).get(name, 0):
                Image.open(path).convert("RGB").save(orig)
        if state.get(name) == key and not a.force:
            continue
        view = "" if a.no_view else os.path.splitext(name)[0].replace("_", " ")
        stamp(path, orig, a.brand, a.project, view, a.rev, a.date, a.height, a.dark)
        state[name] = key
        state.setdefault("_mtimes", {})[name] = os.path.getmtime(path)
        done += 1
        print("stamped %s" % name)

    json.dump(state, open(mpath, "w"), indent=1)
    print("%d of %d page(s) stamped  ->  rev %s, %s" % (done, len(names), a.rev, a.date))
    return 0


if __name__ == "__main__":
    sys.exit(main())
