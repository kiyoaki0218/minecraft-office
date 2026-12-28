# -*- coding: utf-8 -*-
"""Static validation for Phase A (textures / item models / sounds / HUD wiring)."""
from __future__ import annotations

import json
import re
import sys
from pathlib import Path

from PIL import Image

ROOT = Path(__file__).resolve().parents[2]
RP = ROOT / "resourcepack" / "corp_campus_rp"
DP = ROOT / "datapack" / "corp_campus"
DP_FN = DP / "data" / "corp_campus" / "function"
MOD_SRC = ROOT / "mod" / "corp_campus" / "src" / "main"
MOD_RES = MOD_SRC / "resources"

errors: list[str] = []
warnings: list[str] = []


def err(msg: str) -> None:
    errors.append(msg)


def load_json(path: Path):
    try:
        return json.loads(path.read_text(encoding="utf-8"))
    except Exception as exc:  # noqa: BLE001
        err(f"JSON parse failed: {path.relative_to(ROOT)}: {exc}")
        return None


# ---------------------------------------------------------------------------
# 1. JSON syntax (resource pack + mod resources + fabric.mod.json)
# ---------------------------------------------------------------------------
for base in [RP, MOD_RES]:
    for p in base.rglob("*.json"):
        load_json(p)
if not (MOD_RES / "fabric.mod.json").is_file():
    err("fabric.mod.json missing")

# Minecraft 26.3 は min_format / max_format 必須（旧 pack_format/supported_formats は警告・非対応扱い）
for pack_meta in [RP / "pack.mcmeta", DP / "pack.mcmeta"]:
    meta = load_json(pack_meta) or {}
    pack_section = meta.get("pack", {}) if isinstance(meta, dict) else {}
    if "min_format" not in pack_section or "max_format" not in pack_section:
        err(f"{pack_meta.relative_to(ROOT)}: min_format/max_format required for Minecraft 26.3")

fabric = load_json(MOD_RES / "fabric.mod.json") or {}
ep = fabric.get("entrypoints", {})
if "client" not in ep or "com.corpcampus.client.CorpCampusClient" not in ep.get("client", []):
    err("fabric.mod.json: client entrypoint missing")

# ---------------------------------------------------------------------------
# 2. PNG textures
# ---------------------------------------------------------------------------
def check_png(path: Path, expected: tuple[int, int]) -> None:
    if not path.is_file():
        err(f"missing PNG: {path.relative_to(ROOT)}")
        return
    try:
        with Image.open(path) as im:
            if im.size != expected:
                err(f"PNG size mismatch: {path.relative_to(ROOT)} {im.size} != {expected}")
            if im.mode != "RGBA":
                err(f"PNG mode is not RGBA: {path.relative_to(ROOT)} ({im.mode})")
            else:
                alpha = im.getchannel("A")
                if alpha.getbbox() is None:
                    err(f"PNG is fully transparent: {path.relative_to(ROOT)}")
    except Exception as exc:  # noqa: BLE001
        err(f"PNG unreadable: {path.relative_to(ROOT)}: {exc}")


# ---------------------------------------------------------------------------
# 3. Models -> textures / item definitions -> models
# ---------------------------------------------------------------------------
rp_models = RP / "assets"
model_defs = list((rp_models / "minecraft" / "items").glob("*.json")) + list(
    (rp_models / "corp_campus" / "items").glob("*.json")
)

referenced_models: set[str] = set()


def collect_models(node) -> None:
    if isinstance(node, dict):
        for k, v in node.items():
            if k == "model" and isinstance(v, str):
                referenced_models.add(v)
            else:
                collect_models(v)
    elif isinstance(node, list):
        for item in node:
            collect_models(item)


for p in model_defs:
    data = load_json(p)
    if data is None:
        continue
    collect_models(data)

rc_paper = load_json(rp_models / "minecraft" / "items" / "paper.json") or {}
rc_stew = load_json(rp_models / "minecraft" / "items" / "rabbit_stew.json") or {}
if rc_paper.get("model", {}).get("fallback", {}).get("model") != "minecraft:item/paper":
    err("paper.json fallback must be minecraft:item/paper")
if rc_stew.get("model", {}).get("fallback", {}).get("model") != "minecraft:item/rabbit_stew":
    err("rabbit_stew.json fallback must be minecraft:item/rabbit_stew")


def model_exists(resource: str) -> tuple[bool, Path | None]:
    ns, _, path = resource.partition(":")
    if not path:
        ns, path = "minecraft", ns
    cand = RP / "assets" / ns / "models" / f"{path}.json"
    if cand.is_file():
        return True, cand
    cand = MOD_RES / "assets" / ns / "models" / f"{path}.json"
    if cand.is_file():
        return True, cand
    # vanilla fallback: verify against client jar if provided via env or common cache location
    return False, None


vanilla_checked = True
vanilla_jar = Path.home() / ".gradle" / "caches" / "fabric-loom" / "26.3" / "minecraft-client.jar"
vanilla_entries: set[str] | None = None
if vanilla_jar.is_file():
    import zipfile

    with zipfile.ZipFile(vanilla_jar) as zf:
        vanilla_entries = set(zf.namelist())
else:
    vanilla_checked = False

for res in sorted(referenced_models):
    ns, _, path = res.partition(":")
    if not path:
        ns, path = "minecraft", ns
    cand_rp = RP / "assets" / ns / "models" / f"{path}.json"
    cand_mod = MOD_RES / "assets" / ns / "models" / f"{path}.json"
    if cand_rp.is_file() or cand_mod.is_file():
        continue
    entry = f"assets/{ns}/models/{path}.json"
    if vanilla_entries is not None and entry in vanilla_entries:
        continue
    if vanilla_entries is None and ns == "minecraft":
        warnings.append(f"vanilla model not verified (jar not found): {res}")
        continue
    err(f"model definition references missing model: {res}")

# Model JSON -> texture refs
tex_ref_re = re.compile(r'"([a-z0-9_.-]+):([a-z0-9_./-]+)"')
texture_checked = 0
for model_json in list((RP / "assets" / "corp_campus" / "models").rglob("*.json")) + list(
    (MOD_RES / "assets" / "corp_campus" / "models").rglob("*.json")
):
    data = load_json(model_json)
    if not isinstance(data, dict):
        continue
    tex = data.get("textures")
    if not isinstance(tex, dict):
        continue
    for key, val in tex.items():
        if not isinstance(val, str) or val.startswith("#"):
            continue
        ns, _, path = val.partition(":")
        if ns == "corp_campus" and path.startswith("item/"):
            name = path.split("/", 1)[1]
            check_png(RP / "assets" / "corp_campus" / "textures" / "item" / f"{name}.png",
                      (32, 32) if name == "sec_tablet" else (16, 16))
            texture_checked += 1
        elif ns == "corp_campus" and path.startswith("block/"):
            name = path.split("/", 1)[1]
            check_png(RP / "assets" / "corp_campus" / "textures" / "block" / f"{name}.png", (16, 16))
            # RP無効時でも Mod 単体で欠落テクスチャにならないよう Mod 側にも同梱する
            mod_fallback = MOD_RES / "assets" / "corp_campus" / "textures" / "block" / f"{name}.png"
            if not mod_fallback.is_file():
                err(f"missing mod fallback texture: {mod_fallback.relative_to(ROOT)}")
            texture_checked += 1
        elif ns == "minecraft":
            if vanilla_entries is not None:
                entry = f"assets/minecraft/textures/{path}.png"
                if entry not in vanilla_entries:
                    err(f"{model_json.name}: missing vanilla texture {val}")
        else:
            err(f"{model_json.name}: unsupported texture namespace {val}")

# ---------------------------------------------------------------------------
# 4. sounds.json + lang
# ---------------------------------------------------------------------------
expected_sounds = {
    "sfx.card_ok", "sfx.card_deny", "sfx.ev_chime", "sfx.ev_move",
    "sfx.door_heavy", "sfx.ui_click", "sfx.log_alert", "sfx.siren_loop",
    "voice.ev_arrive", "voice.alert_on", "voice.alert_off", "voice.night_info", "voice.checkin_ok",
    "bgm.lobby_day", "bgm.lobby_night", "bgm.basement_hum", "bgm.alert_pulse",
}
sounds = load_json(RP / "assets" / "corp_campus" / "sounds.json")
lang_ja = load_json(RP / "assets" / "corp_campus" / "lang" / "ja_jp.json") or {}
lang_en = load_json(RP / "assets" / "corp_campus" / "lang" / "en_us.json") or {}

if isinstance(sounds, dict):
    if set(sounds.keys()) != expected_sounds:
        err(f"sounds.json keys mismatch: missing={sorted(expected_sounds - set(sounds.keys()))} "
            f"extra={sorted(set(sounds.keys()) - expected_sounds)}")
    for sid, entry in sounds.items():
        if not isinstance(entry, dict):
            err(f"sounds.json[{sid}] is not an object")
            continue
        sub = entry.get("subtitle", "")
        if sub not in lang_ja:
            err(f"sounds.json[{sid}]: subtitle {sub!r} not in ja_jp.json")
        if sub not in lang_en:
            err(f"sounds.json[{sid}]: subtitle {sub!r} not in en_us.json")
        snds = entry.get("sounds", [])
        if not snds:
            err(f"sounds.json[{sid}]: empty sounds[]")
        for s in snds:
            if not isinstance(s, dict):
                err(f"sounds.json[{sid}]: sound entry must be object")
                continue
            if s.get("type") == "event":
                if not str(s.get("name", "")).startswith("minecraft:"):
                    err(f"sounds.json[{sid}]: event sound must reference minecraft:* event")
            elif s.get("type") == "file":
                p = RP / "assets" / "corp_campus" / "sounds" / (s.get("name", "").split(":")[-1] + ".ogg")
                if not p.is_file():
                    err(f"sounds.json[{sid}]: missing file {p.relative_to(RP)}")
            else:
                err(f"sounds.json[{sid}]: unknown sound type {s.get('type')!r}")
else:
    err("sounds.json missing or invalid")

# datapack playsound references -> sounds.json
dp_sound_ids: set[str] = set()
for fn in DP_FN.glob("*.mcfunction"):
    txt = fn.read_text(encoding="utf-8")
    for m in re.finditer(r"playsound corp_campus:([a-z0-9_.-]+)", txt):
        dp_sound_ids.add(m.group(1))
        if isinstance(sounds, dict) and m.group(1) not in sounds:
            err(f"{fn.name}: playsound corp_campus:{m.group(1)} not defined in sounds.json")

mod_sources = "\n".join(p.read_text(encoding="utf-8") for p in MOD_SRC.rglob("*.java"))
for sfx in [k for k in expected_sounds if k.startswith("sfx.")]:
    if sfx in dp_sound_ids:
        continue
    if re.search(r'customSound\("' + re.escape(sfx) + r'"\)', mod_sources):
        continue
    err(f"sfx.{sfx}: not referenced by datapack or mod")

# ---------------------------------------------------------------------------
# 5. give_card / pos_buy custom_model_data <-> item definitions
# ---------------------------------------------------------------------------
card_for_role = [
    "ic_card_guest", "ic_card_emp", "ic_card_service", "ic_card_hotel",
    "ic_card_sec", "ic_card_exec", "ic_card_admin",
]
paper_cases = {c.get("when"): c.get("model", {}).get("model")
               for c in rc_paper.get("model", {}).get("cases", []) if isinstance(c, dict)}
for role, card in enumerate(card_for_role):
    fn = DP_FN / f"give_card_{role}.mcfunction"
    txt = fn.read_text(encoding="utf-8")
    needle = f'minecraft:custom_model_data={{strings:["{card}"]}}'
    if needle not in txt:
        err(f"{fn.name}: missing {needle}")
    if "}],minecraft:custom_model_data=" in txt:
        err(f"{fn.name}: stray ']' after item_name component breaks command parsing")
    if paper_cases.get(card) != f"corp_campus:item/{card}":
        err(f"paper.json: case for {card} missing or mismatched")
    if not (RP / "assets" / "corp_campus" / "models" / "item" / f"{card}.json").is_file():
        err(f"missing item model corp_campus:item/{card}")

pos_buy = (DP_FN / "pos_buy.mcfunction").read_text(encoding="utf-8")
if 'minecraft:custom_model_data={strings:["bento"]}' not in pos_buy:
    err("pos_buy.mcfunction: bento custom_model_data missing")
stew_cases = {c.get("when"): c.get("model", {}).get("model")
              for c in rc_stew.get("model", {}).get("cases", []) if isinstance(c, dict)}
if stew_cases.get("bento") != "corp_campus:item/bento":
    err("rabbit_stew.json: bento case missing")

# ---------------------------------------------------------------------------
# 6. Datapack function IDs / references (command function IDs must be lowercase)
# ---------------------------------------------------------------------------
for fn in sorted(DP_FN.glob("*.mcfunction")):
    if not re.fullmatch(r"[a-z0-9_.-]+", fn.stem):
        err(f"invalid datapack function filename (must be lowercase): {fn.name}")
    for lineno, line in enumerate(fn.read_text(encoding="utf-8").splitlines(), 1):
        if line.lstrip().startswith("#"):
            continue
        for m in re.finditer(r"(?:^|\brun\s+)function\s+corp_campus:([A-Za-z0-9_./-]+)", line):
            target = m.group(1)
            if not re.fullmatch(r"[a-z0-9_.-]+", target):
                err(f"{fn.name}:{lineno}: invalid function id corp_campus:{target}")
            elif not (DP_FN / f"{target}.mcfunction").is_file():
                err(f"{fn.name}:{lineno}: unknown function corp_campus:{target}")

# ---------------------------------------------------------------------------
# 7. HUD floor mapping consistency (B3F..15F)
# ---------------------------------------------------------------------------
elevator_java = (MOD_SRC / "java" / "com" / "corpcampus" / "block" / "ElevatorBlock.java").read_text(encoding="utf-8")
for y in [40, 48, 56, 64, 71, 78, 85, 92, 98, 104, 110, 116, 122, 128, 134, 140, 146, 152]:
    if str(y) not in elevator_java:
        err(f"ElevatorBlock: floor height {y} missing")
if "floorHeightAt" not in elevator_java:
    err("ElevatorBlock: floorHeightAt missing")
hud_java = (MOD_SRC / "java" / "com" / "corpcampus" / "client" / "StatusHud.java").read_text(encoding="utf-8")
for needle in ["floorHeightAt", "cc_credit", "cc_time_phase", "cc_alert", "cc_lockdown"]:
    if needle not in hud_java:
        err(f"StatusHud.java: {needle} missing")

# Fabric entrypoint は public な引数なしコンストラクタをリフレクション生成する
client_java = (MOD_SRC / "java" / "com" / "corpcampus" / "client" / "CorpCampusClient.java").read_text(encoding="utf-8")
if re.search(r"private\s+CorpCampusClient\s*\(", client_java):
    err("CorpCampusClient: constructor must be public (Fabric client entrypoint)")

# 非表示スコアボードはバニラが更新配信しないため Mod パケット同期が必須
status_sync_path = MOD_SRC / "java" / "com" / "corpcampus" / "network" / "StatusSync.java"
if not status_sync_path.is_file():
    err("StatusSync.java missing (HUD scoreboard sync / legacy card migration)")
else:
    status_sync_java = status_sync_path.read_text(encoding="utf-8")
    for needle in ["cc_credit", "cc_time_phase", "cc_alert", "cc_lockdown",
                   "CUSTOM_MODEL_DATA", *card_for_role]:
        if needle not in status_sync_java:
            err(f"StatusSync.java: {needle} missing")
if "StatusSyncPayload" not in client_java or "updateFromServer" not in client_java:
    err("CorpCampusClient: StatusSyncPayload receiver registration missing")

# サイレンは cc_alert=2（警報・ロックダウン）の間、各プレイヤーの位置でループ再生する
# （tick実行の playsound を ~ ~ ~ 1.0 で放送すると発信点から16ブロック以内しか届かない）
siren_lines = [l for l in (DP_FN / "lockdown_tick.mcfunction").read_text(encoding="utf-8").splitlines()
               if "playsound corp_campus:sfx.siren_loop" in l]
if not siren_lines:
    err("lockdown_tick.mcfunction: siren playsound missing")
else:
    for l in siren_lines:
        if "cc_alert matches 2" not in l:
            err("lockdown_tick.mcfunction: siren must run while cc_alert=2 (alarm / lockdown)")
        if "as @a at @s run playsound corp_campus:sfx.siren_loop master @s ~ ~ ~" not in l:
            err("lockdown_tick.mcfunction: siren must play at each player's position (@s)")

# サイレン/警戒音は event.raid.horn（vanilla sounds.json 側の volume=0.01）を
# type=event で参照すると実効音量が 0.01 倍になり無音同然になる。
# 実ファイル (raidhorn_0N) を type=file で直接参照し volume>=0.8 であること。
sounds = load_json(RP / "assets" / "corp_campus" / "sounds.json") or {}
for sid in ["sfx.siren_loop", "voice.alert_on"]:
    reg = sounds.get(sid) or {}
    entries = reg.get("sounds") or []
    if not entries:
        err(f"sounds.json: {sid} missing")
    for e in entries:
        name = str(e.get("name", ""))
        if "event.raid.horn" in name:
            err(f"sounds.json: {sid} must not reference event.raid.horn (vanilla volume=0.01 makes it inaudible)")
        # name may be namespaced (e.g. minecraft:event/raid/raidhorn_01) or default-namespace
        # (event/raid/raidhorn_01); resolve to its path part for the check
        path_part = name.split(":")[-1]
        if e.get("type") != "file" or not path_part.startswith("event/raid/raidhorn_"):
            err(f"sounds.json: {sid} must directly reference raidhorn file (got {name!r}, type={e.get('type')!r})")
        if float(e.get("volume", 1.0)) < 0.8:
            err(f"sounds.json: {sid} volume too low ({e.get('volume')})")

# ---------------------------------------------------------------------------
# Report
# ---------------------------------------------------------------------------
print(f"textures checked: {texture_checked}")
print(f"model refs: {len(referenced_models)}")
print(f"datapack corp_campus sound ids used: {len(dp_sound_ids)}")
if not vanilla_checked:
    print("NOTE: vanilla jar not found; vanilla model/texture refs skipped")
for w in warnings:
    print("WARN:", w)
if errors:
    print(f"\nFAIL: {len(errors)} error(s)")
    for e in errors:
        print(" -", e)
    sys.exit(1)
print("OK: Phase A static validation passed")
