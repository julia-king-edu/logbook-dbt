#!/usr/bin/env python3
"""
Google Play Store feature graphic generator for EN and DE (zero AI, pure Pillow).
Matches the neutral Material You dark palette and frame styling of make_playstore_assets.py.

Output Play Store feature graphic size: 1024x500 (24-bit RGB PNG, no alpha)
"""

import argparse
import subprocess
import sys
from pathlib import Path
from PIL import Image, ImageDraw, ImageFilter, ImageFont

CANVAS_SIZE = (1024, 500)

# --- Neutral Material You dark palette (matching make_playstore_assets.py) ---
BG_TOP = (18, 19, 22)
BG_BOTTOM = (30, 32, 37)
ACCENT_COLOR = (160, 168, 180)
TEXT_COLOR = (242, 244, 247)
SUB_COLOR = (176, 182, 192)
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


def render_feature_graphic(
    icon_path: Path,
    output_path: Path,
    title: str,
    subtitle: str,
    font_bold: str | None = None,
    font_reg: str | None = None,
):
    w, h = CANVAS_SIZE

    # 1. Neutral vertical gradient background
    bg = Image.new("RGB", (w, h), BG_TOP)
    draw_bg = ImageDraw.Draw(bg)
    for y in range(h):
        t = y / (h - 1)
        color = tuple(int(BG_TOP[i] + (BG_BOTTOM[i] - BG_TOP[i]) * t) for i in range(3))
        draw_bg.line([(0, y), (w, y)], fill=color)

    # Subtle neutral glow behind icon on the left
    glow = Image.new("RGBA", (w, h), (0, 0, 0, 0))
    dg = ImageDraw.Draw(glow)
    cx, cy = 228, h // 2
    for rad in range(240, 0, -10):
        alpha = int(18 * (1 - rad / 240) ** 2)
        dg.ellipse([cx - rad, cy - rad, cx + rad, cy + rad], fill=(*ACCENT_COLOR, alpha))
    bg = Image.alpha_composite(bg.convert("RGBA"), glow).convert("RGB")
    draw = ImageDraw.Draw(bg)

    # 2. App icon inside subtle rounded frame with shadow
    icon_size = 216
    bezel = 10
    frame_size = icon_size + bezel * 2
    fx = 120
    fy = (h - frame_size) // 2

    shadow = Image.new("RGBA", (w, h), (0, 0, 0, 0))
    ImageDraw.Draw(shadow).rounded_rectangle(
        [fx - 4, fy + 10, fx + frame_size + 4, fy + frame_size + 18],
        radius=46,
        fill=(0, 0, 0, 150),
    )
    shadow = shadow.filter(ImageFilter.GaussianBlur(18))
    bg = Image.alpha_composite(bg.convert("RGBA"), shadow).convert("RGB")
    draw = ImageDraw.Draw(bg)

    draw.rounded_rectangle(
        [fx, fy, fx + frame_size, fy + frame_size],
        radius=42,
        fill=FRAME_FILL,
        outline=FRAME_OUTLINE,
        width=3,
    )

    icon_raw = Image.open(icon_path).convert("RGBA").resize((icon_size, icon_size), Image.Resampling.LANCZOS)
    mask = Image.new("L", (icon_size, icon_size), 0)
    ImageDraw.Draw(mask).rounded_rectangle([0, 0, icon_size, icon_size], radius=34, fill=255)
    icon_bg = Image.new("RGB", (icon_size, icon_size), FRAME_FILL)
    icon_bg.paste(icon_raw, (0, 0), icon_raw)
    bg.paste(icon_bg, (fx + bezel, fy + bezel), mask)

    # 3. Accent pill + title + subtitle on the right
    text_x = fx + frame_size + 58
    max_text_w = w - text_x - 64

    title_font = None
    title_lines = []
    for size in range(74, 42, -2):
        f = load_font(font_bold, size)
        lines = wrap_text(draw, title, f, max_text_w)
        if len(lines) <= 2 and all(
            draw.textbbox((0, 0), line, font=f)[2] - draw.textbbox((0, 0), line, font=f)[0] <= max_text_w
            for line in lines
        ):
            title_font = f
            title_lines = lines
            break
    if title_font is None:
        title_font = load_font(font_bold, 44)
        title_lines = wrap_text(draw, title, title_font, max_text_w)

    sub_font = load_font(font_reg, 34)
    sub_lines = wrap_text(draw, subtitle, sub_font, max_text_w) if subtitle else []

    pill_h = 6
    pill_gap = 20
    title_heights = [
        draw.textbbox((0, 0), line, font=title_font)[3] - draw.textbbox((0, 0), line, font=title_font)[1]
        for line in title_lines
    ]
    title_spacing = 10
    sub_gap = 18 if sub_lines else 0
    sub_heights = [
        draw.textbbox((0, 0), line, font=sub_font)[3] - draw.textbbox((0, 0), line, font=sub_font)[1]
        for line in sub_lines
    ]
    sub_spacing = 8

    total_h = (
        pill_h
        + pill_gap
        + sum(title_heights)
        + title_spacing * max(0, len(title_lines) - 1)
        + sub_gap
        + sum(sub_heights)
        + sub_spacing * max(0, len(sub_lines) - 1)
    )
    y_cursor = (h - total_h) // 2

    draw.rounded_rectangle(
        [text_x, y_cursor, text_x + 76, y_cursor + pill_h],
        radius=3,
        fill=ACCENT_COLOR,
    )
    y_cursor += pill_h + pill_gap

    for line, lh in zip(title_lines, title_heights):
        draw.text((text_x, y_cursor), line, font=title_font, fill=TEXT_COLOR)
        y_cursor += lh + title_spacing

    if sub_lines:
        y_cursor += sub_gap - title_spacing
        for line, lh in zip(sub_lines, sub_heights):
            draw.text((text_x, y_cursor), line, font=sub_font, fill=SUB_COLOR)
            y_cursor += lh + sub_spacing

    output_path.parent.mkdir(parents=True, exist_ok=True)
    bg.save(output_path, "PNG", optimize=True)
    print(f"Saved {output_path} ({bg.size[0]}x{bg.size[1]}, {bg.mode})")


def prompt_non_empty(label: str) -> str:
    while True:
        val = input(f"{label}: ").strip()
        if val:
            return val
        print("Cannot be empty.")


def main():
    parser = argparse.ArgumentParser(description="Google Play Store EN + DE feature graphic generator.")
    parser.add_argument("--icon", type=Path, default=Path("icon.png"), help="Path to icon.png")
    parser.add_argument("--out-dir", type=Path, default=Path("out"), help="Base output directory")
    parser.add_argument("--title", type=str, default=None, help="Shared title (prompted if omitted)")
    parser.add_argument("--subtitle-en", type=str, default=None, help="English subtitle (prompted if omitted)")
    parser.add_argument("--subtitle-de", type=str, default=None, help="German subtitle (prompted if omitted)")
    parser.add_argument("--font-bold", type=str, default=None, help="Path to bold font")
    parser.add_argument("--font-reg", type=str, default=None, help="Path to regular font")
    args = parser.parse_args()

    if not args.icon.exists():
        print(f"Icon not found: {args.icon}", file=sys.stderr)
        sys.exit(1)

    try:
        title = args.title.strip() if args.title else prompt_non_empty("Title")
        subtitle_en = args.subtitle_en.strip() if args.subtitle_en else prompt_non_empty("Subtitle (EN)")
        subtitle_de = args.subtitle_de.strip() if args.subtitle_de else prompt_non_empty("Subtitle (DE)")
    except KeyboardInterrupt:
        print("Aborted.")
        sys.exit(130)

    font_bold = args.font_bold or find_font(FONT_CANDIDATES_BOLD, "sans-serif:bold")
    font_reg = args.font_reg or find_font(FONT_CANDIDATES_REG, "sans-serif")

    render_feature_graphic(
        icon_path=args.icon,
        output_path=args.out_dir / "en" / "feature_graphic.png",
        title=title,
        subtitle=subtitle_en,
        font_bold=font_bold,
        font_reg=font_reg,
    )
    render_feature_graphic(
        icon_path=args.icon,
        output_path=args.out_dir / "de" / "feature_graphic.png",
        title=title,
        subtitle=subtitle_de,
        font_bold=font_bold,
        font_reg=font_reg,
    )


if __name__ == "__main__":
    main()
