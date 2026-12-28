# -*- coding: utf-8 -*-
"""Phase A: Generate 16x16 / 32x32 pixel-art PNGs for corp_campus resource pack.

Run from repository root:
    python tools/phase_a/gen_textures.py
"""
from __future__ import annotations

import random
from pathlib import Path

from PIL import Image

ROOT = Path(__file__).resolve().parents[2]
RP = ROOT / "resourcepack" / "corp_campus_rp" / "assets" / "corp_campus" / "textures"
ITEM_DIR = RP / "item"
BLOCK_DIR = RP / "block"

# Palette -------------------------------------------------------------------
TRANSPARENT = (0, 0, 0, 0)
OUTLINE = (32, 36, 44, 255)
WHITE = (246, 247, 250, 255)
CREAM = (250, 240, 220, 255)
GOLD = (226, 188, 80, 255)
GOLD_HI = (252, 228, 140, 255)
GOLD_DK = (160, 120, 40, 255)


def clamp(v: int) -> int:
    return max(0, min(255, v))


def shade(c: tuple[int, int, int, int], factor: float) -> tuple[int, int, int, int]:
    return (clamp(int(c[0] * factor)), clamp(int(c[1] * factor)), clamp(int(c[2] * factor)), c[3])


def mix(a: tuple[int, int, int, int], b: tuple[int, int, int, int], t: float) -> tuple[int, int, int, int]:
    return (
        clamp(int(a[0] * (1 - t) + b[0] * t)),
        clamp(int(a[1] * (1 - t) + b[1] * t)),
        clamp(int(a[2] * (1 - t) + b[2] * t)),
        255,
    )


def new_image(w: int, h: int) -> Image.Image:
    return Image.new("RGBA", (w, h), TRANSPARENT)


def blit(px, x0: int, y0: int, rows: list[str], colors: dict[str, tuple[int, int, int, int]]) -> None:
    for j, row in enumerate(rows):
        for i, ch in enumerate(row):
            if ch in colors:
                px[x0 + i, y0 + j] = colors[ch]


def draw_card(base, band, ink, mark_color, mark_rows, *, cool_highlight=None, noise=False, seed=0):
    """16x16 IC card. Card body is x=2..13, y=3..12."""
    img = new_image(16, 16)
    px = img.load()

    # Body
    for y in range(3, 13):
        for x in range(2, 14):
            px[x, y] = base

    # Outline + rounded corners
    for x in range(3, 13):
        px[x, 3] = OUTLINE
        px[x, 12] = OUTLINE
    for y in range(4, 12):
        px[2, y] = OUTLINE
        px[13, y] = OUTLINE

    # Top highlight (row 4) and bottom shade (row 11)
    hi = cool_highlight or mix(base, WHITE, 0.65)
    for x in range(3, 13):
        px[x, 4] = hi
        px[x, 11] = shade(base, 0.86)

    # Colored band rows 6..7
    band_hi = mix(band, WHITE, 0.25)
    band_lo = shade(band, 0.78)
    for x in range(3, 13):
        px[x, 6] = band_hi if x in (3, 12) else band
        px[x, 7] = band_lo

    # Gold chip (2x2) at (4,9)-(5,10)
    px[4, 9] = GOLD_HI
    px[5, 9] = GOLD
    px[4, 10] = GOLD_DK
    px[5, 10] = GOLD

    # Text lines (2 dots) beside the chip
    px[8, 9] = ink
    px[9, 9] = ink
    px[10, 9] = ink
    px[8, 10] = ink
    px[9, 10] = ink

    # Role mark in upper right area (rows 4..5, x=9..12)
    blit(px, 10, 4, mark_rows, {"#": mark_color, "o": ink})

    if noise:
        rng = random.Random(seed)
        for _ in range(10):
            x = rng.randint(3, 12)
            y = rng.choice([4, 5, 6, 7, 8, 9, 10, 11])
            px[x, y] = rng.choice([(226, 90, 110, 255), (255, 170, 190, 255), (180, 180, 190, 255)])

    return img


def draw_ic_cards() -> dict[str, Image.Image]:
    cards: dict[str, Image.Image] = {}

    # role 0: Guest - white + gray band + chip / person dot
    cards["ic_card_guest"] = draw_card(
        WHITE, (150, 156, 166, 255), (120, 126, 136, 255), (120, 126, 136, 255),
        [".#", "##"])

    # role 1: Employee - white + blue band + face frame
    cards["ic_card_emp"] = draw_card(
        (244, 246, 250, 255), (40, 110, 210, 255), (90, 100, 120, 255), (40, 110, 210, 255),
        [".#", "##"])

    # role 2: Service - white + teal band + tray mark
    cards["ic_card_service"] = draw_card(
        (246, 248, 246, 255), (30, 160, 130, 255), (90, 110, 105, 255), (30, 160, 130, 255),
        ["##", ".#"])

    # role 3: Hotel guest - cream + gold band + key
    cards["ic_card_hotel"] = draw_card(
        CREAM, (212, 170, 60, 255), (150, 120, 60, 255), (170, 130, 30, 255),
        ["##", "#."], cool_highlight=mix(CREAM, WHITE, 0.7))

    # role 4: Security - navy + cyan band + shield
    navy = (28, 38, 66, 255)
    cards["ic_card_sec"] = draw_card(
        navy, (0, 190, 220, 255), (190, 225, 235, 255), (0, 220, 250, 255),
        ["###", ".#."], cool_highlight=mix(navy, (80, 110, 160, 255), 0.5))

    # role 5: Executive - purple gray + white band + document seal (audit motif)
    exec_base = (92, 86, 124, 255)
    cards["ic_card_exec"] = draw_card(
        exec_base, (236, 236, 244, 255), (214, 214, 232, 255), (236, 236, 244, 255),
        ["##", "##"], cool_highlight=mix(exec_base, (150, 145, 190, 255), 0.5))

    # role 6: Master / admin - black + red-gold line + star
    black = (22, 22, 26, 255)
    admin = draw_card(
        black, (200, 40, 50, 255), (220, 210, 180, 255), GOLD_HI,
        [".#.", "###"], cool_highlight=(60, 56, 60, 255))
    apx = admin.load()
    for y in (6, 7):
        apx[3, y] = GOLD
        apx[12, y] = GOLD
    cards["ic_card_admin"] = admin

    # extra: audit card (document & stamp)
    audit_base = (140, 136, 156, 255)
    cards["ic_card_audit"] = draw_card(
        audit_base, (238, 238, 246, 255), (232, 232, 242, 255), (246, 246, 252, 255),
        ["##", "##"], cool_highlight=mix(audit_base, WHITE, 0.4))

    # extra: fake card (guest motif with noise + red pixels)
    fake = draw_card(
        WHITE, (150, 156, 166, 255), (120, 126, 136, 255), (170, 80, 90, 255),
        [".#", "##"], noise=True, seed=7)
    fake.load()[4, 9] = (200, 160, 60, 255)
    cards["ic_card_fake"] = fake

    return cards


def draw_bento() -> Image.Image:
    img = new_image(16, 16)
    px = img.load()
    # Outer lacquer box x=2..13, y=4..12
    for y in range(4, 13):
        for x in range(2, 14):
            px[x, y] = (58, 32, 28, 255)
    for x in range(3, 13):
        px[x, 4] = (92, 48, 40, 255)
        px[x, 12] = (32, 18, 16, 255)
    # Inner compartments
    for y in range(6, 11):
        for x in range(4, 8):
            px[x, y] = (246, 243, 230, 255)  # rice
    for y in range(6, 11):
        for x in range(9, 13):
            px[x, y] = (70, 46, 38, 255)
    # Salmon on top right
    for y in range(6, 8):
        px[9, y] = (240, 128, 80, 255)
        px[10, y] = (250, 150, 95, 255)
        px[11, y] = (240, 128, 80, 255)
        px[12, y] = (225, 110, 70, 255)
    # Egg (yellow) bottom right
    for y in range(8, 11):
        for x in range(11, 13):
            px[x, y] = (250, 214, 90, 255)
    px[11, 8] = (255, 238, 150, 255)
    # Greens bottom right-left
    for (x, y) in [(9, 9), (10, 9), (9, 10), (10, 10)]:
        px[x, y] = (70, 160, 70, 255)
    px[9, 9] = (110, 200, 100, 255)
    # Lacquer highlight + divider
    for x in range(3, 13):
        px[x, 5] = (120, 64, 52, 255)
    for y in range(5, 12):
        px[8, y] = (32, 18, 16, 255)
    px[2, 4] = TRANSPARENT
    px[13, 4] = TRANSPARENT
    px[2, 12] = TRANSPARENT
    px[13, 12] = TRANSPARENT
    return img


def draw_sec_tablet() -> Image.Image:
    img = new_image(32, 32)
    px = img.load()
    bezel = (22, 24, 28, 255)
    bezel_hi = (52, 56, 64, 255)
    for y in range(2, 30):
        for x in range(3, 29):
            px[x, y] = bezel
    # rounded corners
    for (x, y) in [(3, 2), (28, 2), (28, 29), (3, 29)]:
        px[x, y] = TRANSPARENT
    # bezel highlight
    for x in range(4, 28):
        px[x, 3] = bezel_hi
    # screen
    screen = (10, 42, 50, 255)
    for y in range(5, 27):
        for x in range(5, 27):
            px[x, y] = screen
    # grid lines
    grid = (0, 110, 120, 255)
    for gx in range(5, 27, 4):
        for y in range(5, 27):
            px[gx, y] = grid
    for gy in range(5, 27, 4):
        for x in range(5, 27):
            px[x, gy] = grid
    # blips
    for (x, y, c) in [
        (9, 8, (90, 255, 190, 255)), (14, 13, (90, 230, 255, 255)),
        (19, 8, (255, 220, 90, 255)), (23, 18, (90, 255, 190, 255)),
        (10, 22, (90, 230, 255, 255)), (18, 22, (255, 110, 110, 255)),
    ]:
        px[x, y] = c
        px[x + 1, y] = c
    # camera indicator dot
    px[15, 2] = (60, 64, 72, 255)
    px[16, 2] = (60, 64, 72, 255)
    return img


def draw_audit_ledger() -> Image.Image:
    img = new_image(16, 16)
    px = img.load()
    cover = (62, 66, 74, 255)
    spine = (40, 42, 48, 255)
    for y in range(2, 14):
        for x in range(3, 13):
            px[x, y] = cover
    for y in range(2, 14):
        px[3, y] = spine
        px[12, y] = (222, 222, 214, 255)  # pages edge
        px[13, y] = OUTLINE
    for x in range(3, 14):
        px[x, 2] = OUTLINE
        px[x, 13] = OUTLINE
    # green text lines
    for y in (4, 6, 8, 10):
        for x in range(5, 11):
            px[x, y] = (80, 200, 120, 255) if (x + y) % 3 else (50, 140, 90, 255)
    # bookmark
    px[9, 2] = (210, 60, 60, 255)
    px[9, 3] = (210, 60, 60, 255)
    return img


def draw_radio() -> Image.Image:
    img = new_image(16, 16)
    px = img.load()
    body = (38, 40, 46, 255)
    for y in range(6, 14):
        for x in range(4, 14):
            px[x, y] = body
    for x in range(4, 14):
        px[x, 6] = (74, 78, 88, 255)
        px[x, 13] = OUTLINE
    for y in range(6, 14):
        px[4, y] = OUTLINE
        px[13, y] = OUTLINE
    # antenna
    for (x, y) in [(4, 5), (3, 4), (3, 3), (2, 2), (2, 1)]:
        px[x, y] = (150, 156, 166, 255)
    # green LED
    px[5, 7] = (80, 240, 120, 255)
    px[6, 7] = (40, 180, 90, 255)
    # speaker grille
    for y in range(8, 12):
        for x in range(5, 10):
            if (x + y) % 2 == 0:
                px[x, y] = (64, 68, 76, 255)
    # knob
    px[11, 11] = (200, 204, 212, 255)
    px[12, 11] = (120, 124, 132, 255)
    return img


def draw_stun_baton() -> Image.Image:
    img = new_image(16, 16)
    px = img.load()
    # diagonal handle from (3,12) to (7,8)
    for i in range(5):
        x = 3 + i
        y = 12 - i
        px[x, y] = (34, 36, 42, 255)
        px[x + 1, y] = (58, 62, 70, 255)
    # yellow guard band
    px[7, 7] = (240, 205, 60, 255)
    px[8, 7] = (240, 205, 60, 255)
    # shaft
    for i in range(3):
        x = 8 + i
        y = 6 - i
        px[x, y] = (150, 156, 166, 255)
        px[x + 1, y] = (100, 106, 116, 255)
    # cyan tip
    px[12, 3] = (140, 245, 255, 255)
    px[13, 3] = (80, 220, 245, 255)
    px[12, 2] = (200, 250, 255, 255)
    px[13, 4] = (60, 190, 220, 255)
    return img


def draw_wrench() -> Image.Image:
    img = new_image(16, 16)
    px = img.load()
    # yellow rubber grip (bottom-left)
    for i in range(4):
        x = 2 + i
        y = 13 - i
        px[x, y] = (240, 200, 50, 255)
        px[x + 1, y] = (190, 150, 30, 255)
    # silver shaft
    for i in range(5):
        x = 6 + i
        y = 9 - i
        px[x, y] = (205, 210, 218, 255)
        px[x + 1, y] = (140, 146, 156, 255)
    # open head top-right
    for (x, y) in [(10, 4), (11, 3), (12, 3), (13, 4), (13, 5), (12, 6), (11, 6), (10, 5), (11, 4), (12, 5)]:
        px[x, y] = (215, 220, 228, 255)
    px[11, 4] = (120, 126, 136, 255)
    px[12, 4] = TRANSPARENT
    px[12, 5] = TRANSPARENT
    return img


def draw_evidence_case() -> Image.Image:
    img = new_image(16, 16)
    px = img.load()
    silver = (186, 192, 202, 255)
    silver_dk = (120, 126, 138, 255)
    silver_hi = (226, 230, 238, 255)
    for y in range(5, 13):
        for x in range(2, 14):
            px[x, y] = silver
    # outline
    for x in range(2, 14):
        px[x, 5] = silver_hi
        px[x, 12] = silver_dk
    for y in range(5, 13):
        px[2, y] = silver_dk
        px[13, y] = silver_dk
    # seam
    for x in range(3, 13):
        px[x, 8] = silver_dk
    # handle
    for x in range(6, 10):
        px[x, 4] = (74, 78, 88, 255)
    # clasps
    px[4, 8] = (80, 84, 94, 255)
    px[11, 8] = (80, 84, 94, 255)
    # red seal tag
    for y in range(7, 10):
        for x in range(9, 11):
            px[x, y] = (206, 48, 52, 255)
    px[9, 8] = (250, 240, 240, 255)
    return img


def draw_breaker_key() -> Image.Image:
    img = new_image(16, 16)
    px = img.load()
    # bow (ring) x=2..6, y=4..8 yellow with black stripes
    for y in range(4, 9):
        for x in range(2, 7):
            d = abs(x - 4) + abs(y - 6)
            if d <= 2 and d >= 1:
                px[x, y] = (245, 205, 40, 255) if (x + y) % 2 == 0 else (34, 34, 38, 255)
    # shaft
    for x in range(7, 13):
        px[x, 6] = (245, 205, 40, 255)
        px[x, 7] = (180, 145, 30, 255)
    # teeth
    px[10, 8] = (245, 205, 40, 255)
    px[12, 8] = (245, 205, 40, 255)
    px[13, 6] = (245, 205, 40, 255)
    # hole in bow
    px[4, 6] = TRANSPARENT
    return img


def draw_room_receipt() -> Image.Image:
    img = new_image(16, 16)
    px = img.load()
    paper = (248, 245, 232, 255)
    for y in range(2, 13):
        for x in range(4, 12):
            px[x, y] = paper
    for y in range(2, 13):
        px[4, y] = (196, 192, 180, 255)
        px[11, y] = (196, 192, 180, 255)
    for x in range(4, 12):
        px[x, 2] = (196, 192, 180, 255)
    # zigzag torn bottom
    for x in range(4, 12):
        if x % 2 == 0:
            px[x, 12] = (214, 210, 198, 255)
        else:
            px[x, 13] = (214, 210, 198, 255)
    # text lines
    for y in (4, 6, 8):
        for x in range(5, 11):
            px[x, y] = (140, 140, 146, 255)
    # barcode
    for x in range(5, 11):
        if x % 2 == 0:
            for y in range(10, 12):
                px[x, y] = (40, 40, 46, 255)
    return img


def draw_block_textures() -> dict[str, Image.Image]:
    result: dict[str, Image.Image] = {}
    rng = random.Random(42)

    def metal_base() -> Image.Image:
        img = Image.new("RGBA", (16, 16), (0, 0, 0, 255))
        px = img.load()
        for y in range(16):
            for x in range(16):
                v = rng.choice([52, 56, 60, 64])
                px[x, y] = (v - 6, v, v + 8, 255)
        # border
        for i in range(16):
            px[i, 0] = (30, 34, 40, 255)
            px[i, 15] = (28, 32, 38, 255)
            px[0, i] = (34, 38, 44, 255)
            px[15, i] = (36, 40, 46, 255)
        for x in range(1, 15):
            px[x, 1] = (78, 84, 94, 255)
        return img

    def reader(on: bool) -> Image.Image:
        img = metal_base()
        px = img.load()
        # small screen x=3..8, y=3..5
        screen_bg = (24, 66, 60, 255) if on else (20, 38, 46, 255)
        for y in range(3, 6):
            for x in range(3, 9):
                px[x, y] = screen_bg
        px[3, 3] = (60, 70, 80, 255)
        px[8, 3] = (60, 70, 80, 255)
        if on:
            for x in range(4, 8):
                px[x, 4] = (90, 240, 170, 255)
        else:
            px[5, 4] = (80, 110, 120, 255)
        # LED
        if on:
            px[11, 3] = (170, 255, 190, 255)
            px[12, 3] = (70, 235, 110, 255)
            px[11, 4] = (70, 235, 110, 255)
            px[12, 4] = (40, 170, 80, 255)
        else:
            px[11, 3] = (190, 70, 70, 255)
            px[12, 3] = (150, 40, 40, 255)
            px[11, 4] = (130, 36, 36, 255)
            px[12, 4] = (96, 28, 28, 255)
        # card slot
        for x in range(9, 14):
            px[x, 10] = (16, 18, 22, 255)
            px[x, 11] = (86, 92, 102, 255)
        # keypad dots
        for y in (7, 9, 11):
            for x in (3, 5, 7):
                if y == 11 and x == 7:
                    continue
                px[x, y] = (92, 98, 108, 255)
        return img

    result["ic_card_reader_off"] = reader(False)
    result["ic_card_reader_on"] = reader(True)

    # Elevator block
    img = Image.new("RGBA", (16, 16), (0, 0, 0, 255))
    px = img.load()
    for y in range(16):
        for x in range(16):
            v = 118 + ((x * 7 + y * 13) % 9)
            px[x, y] = (v, v + 4, v + 10, 255)
    for i in range(16):
        px[i, 0] = (66, 70, 78, 255)
        px[i, 15] = (46, 50, 58, 255)
        px[0, i] = (72, 76, 84, 255)
        px[15, i] = (56, 60, 68, 255)
    for x in range(1, 15):
        px[x, 1] = (176, 180, 188, 255)
    # center seam
    for y in range(2, 15):
        px[8, y] = (82, 86, 94, 255)
    # display strip x=3..12, y=2..4
    for y in range(2, 5):
        for x in range(3, 13):
            px[x, y] = (18, 22, 26, 255)
    for x in (4, 6, 8, 10, 11):
        px[x, 3] = (250, 196, 60, 255)
    # buttons
    px[5, 8] = (230, 232, 238, 255)
    px[5, 9] = (140, 144, 152, 255)
    px[11, 8] = (230, 232, 238, 255)
    px[11, 9] = (140, 144, 152, 255)
    px[5, 12] = (60, 64, 72, 255)
    px[11, 12] = (60, 64, 72, 255)
    result["elevator_block"] = img
    return result


def save(img: Image.Image, path: Path) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    img.save(path, "PNG")


def main() -> None:
    cards = draw_ic_cards()
    items: dict[str, Image.Image] = dict(cards)
    items["bento"] = draw_bento()
    items["sec_tablet"] = draw_sec_tablet()
    items["audit_ledger"] = draw_audit_ledger()
    items["radio_transceiver"] = draw_radio()
    items["stun_baton"] = draw_stun_baton()
    items["maint_wrench"] = draw_wrench()
    items["evidence_case"] = draw_evidence_case()
    items["breaker_key"] = draw_breaker_key()
    items["room_receipt"] = draw_room_receipt()

    for name, img in sorted(items.items()):
        save(img, ITEM_DIR / f"{name}.png")

    blocks = draw_block_textures()
    for name, img in sorted(blocks.items()):
        save(img, BLOCK_DIR / f"{name}.png")

    print(f"item textures: {len(items)}")
    for name, img in sorted(items.items()):
        print(f"  {name}.png {img.size[0]}x{img.size[1]}")
    print(f"block textures: {len(blocks)}")
    for name, img in sorted(blocks.items()):
        print(f"  {name}.png {img.size[0]}x{img.size[1]}")


if __name__ == "__main__":
    main()
