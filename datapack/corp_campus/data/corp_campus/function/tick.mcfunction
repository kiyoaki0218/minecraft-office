# 毎tick実行（data/minecraft/tags/function/tick.json から呼ばれる）
# 建築・検証で暗いため常時暗視を付与（見た目用・パーティクル非表示）

effect give @a minecraft:night_vision infinite 0 true

# コンビニPOSレジ決済トリガー（Step 2-2）
function corp_campus:pos_register

# 自動ドア＆権限扉の簡易判定（Step 2-3）
function corp_campus:door_tick

# 不法侵入警報・独房収監・監視室リセット（Step 2-4）
function corp_campus:security_tick
