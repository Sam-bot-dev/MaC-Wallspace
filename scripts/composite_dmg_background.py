#!/usr/bin/env python3
"""
Generate a crisp 2x Retina (1320x840 @ 144 DPI = 660x420 points) macOS DMG
installer background using Omarchy Retro-82: Dusk Guardian from Resources/Wallpapers/.
"""

import glob
import math
import os
import random
import sys
from PIL import Image, ImageDraw, ImageFont


def get_font(size, bold=False):
    font_paths = [
        "/System/Library/Fonts/Supplemental/Arial Bold.ttf" if bold else "/System/Library/Fonts/Supplemental/Arial.ttf",
        "/System/Library/Fonts/SFNS.ttf",
        "/System/Library/Fonts/HelveticaNeue.ttc",
        "/System/Library/Fonts/Helvetica.ttc",
    ]
    for p in font_paths:
        if os.path.exists(p):
            try:
                return ImageFont.truetype(p, size)
            except Exception:
                pass
    return ImageFont.load_default()


def pick_dmg_wallpaper(root_dir):
    wp_dir = os.path.join(root_dir, "Resources", "Wallpapers")
    preferred = os.path.join(wp_dir, "CA000000-0000-0000-0000-000000000039.jpg")  # Omarchy Retro 82: Dusk Guardian
    if os.path.exists(preferred):
        return preferred
    if not os.path.isdir(wp_dir):
        return None
    candidates = []
    for ext in ("*.jpg", "*.jpeg", "*.png"):
        for path in glob.glob(os.path.join(wp_dir, ext)):
            if os.path.getsize(path) > 50_000:
                candidates.append(path)
    return random.choice(sorted(candidates)) if candidates else None


def fit_cover(img, target_w, target_h):
    src_w, src_h = img.size
    scale = max(target_w / src_w, target_h / src_h)
    new_w = int(round(src_w * scale))
    new_h = int(round(src_h * scale))
    resized = img.resize((new_w, new_h), Image.Resampling.LANCZOS)
    left = (new_w - target_w) // 2
    top = (new_h - target_h) // 2
    return resized.crop((left, top, left + target_w, top + target_h))


def draw_curved_arrow(draw, start, end, control, color=(255, 255, 255, 255), width=6):
    num_steps = 120
    points = []
    for i in range(num_steps + 1):
        t = i / num_steps
        x = (1 - t) ** 2 * start[0] + 2 * (1 - t) * t * control[0] + t ** 2 * end[0]
        y = (1 - t) ** 2 * start[1] + 2 * (1 - t) * t * control[1] + t ** 2 * end[1]
        points.append((x, y))

    for i in range(len(points) - 1):
        draw.line([points[i], points[i + 1]], fill=color, width=width)

    t = 0.95
    prev_x = (1 - t) ** 2 * start[0] + 2 * (1 - t) * t * control[0] + t ** 2 * end[0]
    prev_y = (1 - t) ** 2 * start[1] + 2 * (1 - t) * t * control[1] + t ** 2 * end[1]

    dx = end[0] - prev_x
    dy = end[1] - prev_y
    angle = math.atan2(dy, dx)

    arrow_len = width * 4.0
    arrow_angle = math.radians(28)

    p1 = end
    p2 = (end[0] - arrow_len * math.cos(angle - arrow_angle),
          end[1] - arrow_len * math.sin(angle - arrow_angle))
    p3 = (end[0] - arrow_len * math.cos(angle + arrow_angle),
          end[1] - arrow_len * math.sin(angle + arrow_angle))

    draw.polygon([p1, p2, p3], fill=color)


def create_dmg_background(output_path):
    # Render and KEEP at full 2x Retina resolution (1320x840 @ 144 DPI -> 660x420 pt in Finder)
    w2x, h2x = 1320, 840
    root_dir = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
    wallpaper_path = pick_dmg_wallpaper(root_dir)

    if wallpaper_path:
        try:
            src_img = Image.open(wallpaper_path).convert("RGBA")
            bg = fit_cover(src_img, w2x, h2x)
            scrim = Image.new("RGBA", (w2x, h2x), (8, 10, 16, 95))
            bg = Image.alpha_composite(bg, scrim)
            print(f"✓ Using DMG wallpaper: {os.path.basename(wallpaper_path)}")
        except Exception:
            bg = Image.new("RGBA", (w2x, h2x), (13, 14, 18, 255))
    else:
        bg = Image.new("RGBA", (w2x, h2x), (13, 14, 18, 255))

    draw = ImageDraw.Draw(bg)

    title_font = get_font(34, bold=True)
    sub_font = get_font(20, bold=False)
    arrow_font = get_font(28, bold=True)
    tip_title_font = get_font(22, bold=True)
    tip_body_font = get_font(20, bold=False)

    # Top Header Pill Badge
    header_box = [w2x // 2 - 285, 34, w2x // 2 + 285, 114]
    draw.rounded_rectangle(header_box, radius=40, fill=(10, 12, 18, 225), outline=(255, 255, 255, 75), width=2)
    draw.text((w2x // 2, 60), "MaC Wallspace", fill=(255, 255, 255, 255), font=title_font, anchor="mm")
    draw.text((w2x // 2, 92), "Native Live Wallpaper Engine for Older Macs", fill=(205, 210, 225, 245), font=sub_font, anchor="mm")

    # Curved Arrow from Left (x: 440) to Right (x: 880)
    start_pt = (440, 410)
    end_pt = (880, 410)
    control_pt = (660, 300)

    draw_curved_arrow(draw, (start_pt[0], start_pt[1] + 3), (end_pt[0], end_pt[1] + 3), (control_pt[0], control_pt[1] + 3), color=(0, 0, 0, 210), width=9)
    draw_curved_arrow(draw, start_pt, end_pt, control_pt, color=(250, 252, 255, 255), width=7)

    text_pos = (660, 260)
    for ox, oy in [(-2, 0), (2, 0), (0, -2), (0, 2)]:
        draw.text((text_pos[0] + ox, text_pos[1] + oy), "drag and drop", fill=(0, 0, 0, 235), font=arrow_font, anchor="mm")
    draw.text(text_pos, "drag and drop", fill=(255, 255, 255, 255), font=arrow_font, anchor="mm")

    # Bottom Frosted Glass Help Pill (Gatekeeper Helper)
    pill_rect = [100, 715, w2x - 100, 806]
    draw.rounded_rectangle(pill_rect, radius=24, fill=(10, 12, 18, 225), outline=(255, 255, 255, 65), width=2)
    draw.text((w2x // 2, 742), "First Launch: Open Applications in Finder", fill=(255, 215, 80, 255), font=tip_title_font, anchor="mm")
    draw.text((w2x // 2, 777), "Right-Click 'Mac Wallspace' → Select 'Open' (Press Open twice to approve)", fill=(230, 235, 245, 245), font=tip_body_font, anchor="mm")

    # Save at full 1320x840 with 144 DPI so macOS Finder displays razor-sharp Retina text
    bg.save(output_path, "PNG", dpi=(144, 144))
    print(f"✓ Created crisp 2x Retina DMG background: {output_path}")


if __name__ == "__main__":
    dst = sys.argv[1] if len(sys.argv) > 1 else "Resources/icon_assets/dmg_background.png"
    create_dmg_background(dst)
