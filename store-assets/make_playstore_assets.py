#!/usr/bin/env python3
"""
Interactive Google Play Store screenshot generator (zero AI, pure Pillow).
Walks through ./de and ./en (or any --dir), asks per file whether to include it,
then prompts for headline and subtitle, and saves a JSON manifest so you can
re-run non-interactively later with --manifest.

Default source screenshot size: 1080x2424
Output Play Store canvas size:    1080x1920 (24-bit RGB PNG, no alpha)
"""

import argparse
import json
import subprocess
import sys
from pathlib import Path
from PIL import Image, ImageDraw, ImageFilter, ImageFont

# --- Neutral Material You dark palette ---
CANVAS_SIZE = (1080, 1920)
EXPECTED_SHOT_SIZE = (1080, 2424)

BG_TOP = (18, 19, 22)            # Neutral Material dark surface
BG_BOTTOM = (30, 32, 37)         # Subtle neutral elevation
ACCENT_COLOR = (160, 168, 180)   # Neutral slate-silver pill
TEXT_COLOR = (242, 244, 247)     # High-contrast off-white
SUB_COLOR = (176, 182, 192)      # Neutral secondary text
FRAME_FILL = (36, 39, 44)
FRAME_OUTLINE = (78, 83, 92)

FONT_CANDIDATES_BOLD = [
    "/usr/share/fonts/TTF/Inter-Bold.ttf",
    "/usr/share/fonts/google-fonts/Inter-Bold.ttf",
    "/usr/share/fonts/truetype/inter/Inter-Bold.ttf",
    "/usr/share/fonts/noto/NotoSans-Bold.ttf",
    "/usr/share/fonts/truetype/noto/NotoSans-Bold.ttf",
    "/usr/share/fonts/opentype/urw-base35/NimbusSans-Bold.otf",
    "/usr/share/fonts/truetype/dejavu/DejaVuSans-Bold.ttf",
    r"C:\Windows\Fonts\arialbd.ttf",
    "/System/Library/Fonts/Supplemental/Arial Bold.ttf",
]

FONT_CANDIDATES_REG = [
    "/usr/share/fonts/TTF/Inter-Regular.ttf",
    "/usr/share/fonts/google-fonts/Inter-Regular.ttf",
    "/usr/share/fonts/GoogleSans-Regular.ttf",
    "/usr/share/fonts/noto/NotoSans-Regular.ttf",
    "/usr/share/fonts/truetype/dejavu/DejaVuSans.ttf",
    r"C:\Windows\Fonts\arial.ttf",
    "/System/Library/Fonts/Supplemental/Arial.ttf",
]

FILE_ORDER = [
    "curve.png",
    "chain.png",
    "log.png",
    "goals.png",
    "goals-combined.png",
    "goals-light.png",
    "review.png",
    "review-combined.png",
    "review-material-you.png",
]


def fc_match(pattern: str) -> str | None:
    try:
        out = subprocess.check_output(
            ["fc-match", "-f", "%{file}\n", pattern],
            text=True,
            stderr=subprocess.DEVNULL,
        ).strip()
        if out and Path(out).exists():
            return out
    except (FileNotFoundError, subprocess.SubprocessError):
        pass
    return None


def find_font(candidates: list[str], fc_pattern: str) -> str | None:
    for path in candidates:
        if Path(path).exists():
            return path
    return fc_match(fc_pattern)


def load_font(path: str | None, size: int):
    if path:
        try:
            return ImageFont.truetype(path, size)
        except OSError:
            pass
    raise RuntimeError(
        f"Could not load TrueType/OpenType font from {path!r}. "
        "Pass --font-bold and --font-reg with explicit .ttf/.otf paths."
    )


def wrap_text(draw, text: str, font, max_width: int) -> list[str]:
    words = text.split()
    if not words:
        return []
    lines, cur = [], ""
    for word in words:
        test = f"{cur} {word}".strip()
        bbox = draw.textbbox((0, 0), test, font=font)
        if bbox[2] - bbox[0] <= max_width:
            cur = test
        else:
            if cur:
                lines.append(cur)
            cur = word
    if cur:
        lines.append(cur)
    return lines


def fit_headline_font(draw, headline: str, font_path: str | None, max_width: int, start_size: int = 104, min_size: int = 64):
    for size in range(start_size, min_size - 1, -4):
        font = load_font(font_path, size)
        lines = wrap_text(draw, headline, font, max_width)
        if len(lines) <= 2 and all(
            draw.textbbox((0, 0), line, font=font)[2] - draw.textbbox((0, 0), line, font=font)[0] <= max_width
            for line in lines
        ):
            return font, lines
    font = load_font(font_path, min_size)
    return font, wrap_text(draw, headline, font, max_width)


def render_slide(input_path, output_path, headline, subtitle="", font_bold=None, font_reg=None):
    w, h = CANVAS_SIZE

    # 1. Neutral vertical gradient background
    bg = Image.new("RGB", (w, h), BG_TOP)
    draw_bg = ImageDraw.Draw(bg)
    for y in range(h):
        t = y / (h - 1)
        color = tuple(int(BG_TOP[i] + (BG_BOTTOM[i] - BG_TOP[i]) * t) for i in range(3))
        draw_bg.line([(0, y), (w, y)], fill=color)

    # Subtle neutral glow behind phone top edge
    glow = Image.new("RGBA", (w, h), (0, 0, 0, 0))
    dg = ImageDraw.Draw(glow)
    cx, cy = w // 2, int(h * 0.50)
    for rad in range(440, 0, -15):
        alpha = int(14 * (1 - rad / 440) ** 2)
        dg.ellipse([cx - rad, cy - rad, cx + rad, cy + rad], fill=(*ACCENT_COLOR, alpha))
    bg = Image.alpha_composite(bg.convert("RGBA"), glow).convert("RGB")
    draw = ImageDraw.Draw(bg)

    # 2. Pill bar + large centered headline & subtitle
    max_text_w = w - 104
    y_cursor = 112

    bar_w, bar_h = 84, 7
    draw.rounded_rectangle(
        [(w - bar_w) // 2, y_cursor - 38, (w + bar_w) // 2, y_cursor - 38 + bar_h],
        radius=4,
        fill=ACCENT_COLOR,
    )

    f_head, head_lines = fit_headline_font(draw, headline, font_bold, max_text_w, start_size=104, min_size=64)
    for line in head_lines:
        bbox = draw.textbbox((0, 0), line, font=f_head)
        lw, lh = bbox[2] - bbox[0], bbox[3] - bbox[1]
        draw.text(((w - lw) // 2, y_cursor), line, font=f_head, fill=TEXT_COLOR)
        y_cursor += lh + 18

    if subtitle:
        f_sub = load_font(font_reg, 50)
        y_cursor += 12
        for line in wrap_text(draw, subtitle, f_sub, max_text_w):
            bbox = draw.textbbox((0, 0), line, font=f_sub)
            lw, lh = bbox[2] - bbox[0], bbox[3] - bbox[1]
            draw.text(((w - lw) // 2, y_cursor), line, font=f_sub, fill=SUB_COLOR)
            y_cursor += lh + 14

    # 3. Rounded device frame with soft shadow
    shot = Image.open(input_path).convert("RGB")
    top_margin = max(y_cursor + 56, 380)
    bottom_margin = 44
    side_margin = 148
    avail_w = w - 2 * side_margin
    avail_h = h - top_margin - bottom_margin

    scale = min(avail_w / shot.width, avail_h / shot.height)
    new_w, new_h = int(shot.width * scale), int(shot.height * scale)
    shot = shot.resize((new_w, new_h), Image.Resampling.LANCZOS)

    bezel = 14
    frame_w, frame_h = new_w + bezel * 2, new_h + bezel * 2
    fx = (w - frame_w) // 2
    fy = top_margin + (avail_h - frame_h) // 2

    shadow = Image.new("RGBA", (w, h), (0, 0, 0, 0))
    ImageDraw.Draw(shadow).rounded_rectangle(
        [fx - 4, fy + 16, fx + frame_w + 4, fy + frame_h + 24],
        radius=56,
        fill=(0, 0, 0, 150),
    )
    shadow = shadow.filter(ImageFilter.GaussianBlur(24))
    bg = Image.alpha_composite(bg.convert("RGBA"), shadow).convert("RGB")
    draw = ImageDraw.Draw(bg)

    draw.rounded_rectangle(
        [fx, fy, fx + frame_w, fy + frame_h],
        radius=50,
        fill=FRAME_FILL,
        outline=FRAME_OUTLINE,
        width=3,
    )

    mask = Image.new("L", (new_w, new_h), 0)
    ImageDraw.Draw(mask).rounded_rectangle([0, 0, new_w, new_h], radius=38, fill=255)
    bg.paste(shot, (fx + bezel, fy + bezel), mask)

    out_file = Path(output_path)
    out_file.parent.mkdir(parents=True, exist_ok=True)
    bg.save(out_file, "PNG", optimize=True)
    print(f"  -> Saved {out_file} ({bg.size[0]}x{bg.size[1]}, {bg.mode})")


def discover_files(base_dir: Path, locales: list[str]):
    items = []
    for locale in locales:
        loc_dir = base_dir / locale
        if not loc_dir.is_dir():
            continue
        files = [p for p in loc_dir.iterdir() if p.is_file() and p.suffix.lower() == ".png"]
        order_map = {name: i for i, name in enumerate(FILE_ORDER)}
        files.sort(key=lambda p: (order_map.get(p.name, len(FILE_ORDER)), p.name))
        for f in files:
            items.append((locale, f))
    return items


def ask_yes_no(prompt: str, default: bool = True) -> bool:
    suffix = "[Y/n]" if default else "[y/N]"
    while True:
        ans = input(f"{prompt} {suffix}: ").strip().lower()
        if not ans:
            return default
        if ans in ("y", "yes", "j", "ja"):
            return True
        if ans in ("n", "no", "nein"):
            return False
        print("Please enter y or n.")


def run_interactive(base_dir: Path, out_dir: Path, locales: list[str], manifest_path: Path, font_bold, font_reg):
    items = discover_files(base_dir, locales)
    if not items:
        print(f"No PNG screenshots found under {base_dir} for locales {locales}.")
        sys.exit(1)

    manifest = []
    print(f"Found {len(items)} screenshots across {', '.join(locales)}.")
    print("Tip: press Enter on subtitle to skip it, or Ctrl+C to abort.\n")

    for idx, (locale, src_path) in enumerate(items, start=1):
        with Image.open(src_path) as im:
            size = im.size
        size_note = "" if size == EXPECTED_SHOT_SIZE else f"  [WARN: {size[0]}x{size[1]}, expected 1080x2424]"

        print(f"[{idx}/{len(items)}] {locale}/{src_path.name} ({size[0]}x{size[1]}){size_note}")
        use_it = ask_yes_no("  Use this screenshot?", default=True)
        if not use_it:
            manifest.append({
                "locale": locale,
                "input": str(src_path),
                "output": str(out_dir / locale / src_path.name),
                "include": False,
                "headline": "",
                "subtitle": "",
            })
            print()
            continue

        headline = ""
        while not headline:
            headline = input("  Headline (above screenshot): ").strip()
            if not headline:
                print("  Headline cannot be empty.")

        subtitle = input("  Subtitle (optional, Enter to skip): ").strip()
        out_path = out_dir / locale / src_path.name

        render_slide(src_path, out_path, headline, subtitle, font_bold=font_bold, font_reg=font_reg)
        manifest.append({
            "locale": locale,
            "input": str(src_path),
            "output": str(out_path),
            "include": True,
            "headline": headline,
            "subtitle": subtitle,
        })
        print()

    manifest_path.parent.mkdir(parents=True, exist_ok=True)
    manifest_path.write_text(json.dumps(manifest, indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
    print(f"Saved manifest to {manifest_path}")


def run_from_manifest(manifest_path: Path, font_bold, font_reg):
    entries = json.loads(manifest_path.read_text(encoding="utf-8"))
    included = [e for e in entries if e.get("include")]
    print(f"Rendering {len(included)} included slides from {manifest_path}...")
    for e in included:
        render_slide(
            e["input"],
            e["output"],
            e.get("headline", ""),
            e.get("subtitle", ""),
            font_bold=font_bold,
            font_reg=font_reg,
        )


def main():
    parser = argparse.ArgumentParser(description="Interactive Google Play Store screenshot builder.")
    parser.add_argument("--dir", type=Path, default=Path("."), help="Base directory containing de/ and en/")
    parser.add_argument("--out", type=Path, default=Path("out"), help="Output directory")
    parser.add_argument("--locales", nargs="+", default=["de", "en"], help="Locale folders to walk")
    parser.add_argument("--manifest", type=Path, default=Path("playstore_manifest.json"), help="Manifest JSON path")
    parser.add_argument("--render-manifest", action="store_true", help="Re-render from existing manifest without prompts")
    parser.add_argument("--font-bold", type=str, default=None, help="Path to bold font")
    parser.add_argument("--font-reg", type=str, default=None, help="Path to regular font")
    args = parser.parse_args()

    font_bold = args.font_bold or find_font(FONT_CANDIDATES_BOLD, "sans-serif:bold")
    font_reg = args.font_reg or find_font(FONT_CANDIDATES_REG, "sans-serif")
    print(f"Using fonts -> bold: {font_bold} | regular: {font_reg}")

    if args.render_manifest:
        run_from_manifest(args.manifest, font_bold, font_reg)
    else:
        try:
            run_interactive(args.dir, args.out, args.locales, args.manifest, font_bold, font_reg)
        except KeyboardInterrupt:
            print("\nAborted.")
            sys.exit(130)


if __name__ == "__main__":
    main()
