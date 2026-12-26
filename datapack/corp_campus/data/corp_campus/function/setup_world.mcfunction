# Step 0-1: テストワールド初期設定コマンド
# 実行方法: /function corp_campus:setup_world

# 建築・検証しやすいように天候・モブ湧き・時間進行を固定
gamerule doDaylightCycle false
gamerule doWeatherCycle false
gamerule doMobSpawning false
gamerule doTileDrops false
gamerule keepInventory true
time set day
weather clear

# 原点 (0, 64, 0) に目印ブロックを設置（中央広場の真上）
setblock 0 63 0 minecraft:beacon
setblock 0 64 0 minecraft:gold_block

# スポーン地点を原点付近の安全位置へ設定
setworldspawn 0 65 0

tellraw @a [{"text":"[CorpCampus] ","color":"gold","bold":true},{"text":"Step 0-1 テストワールド初期設定を完了しました。原点 (0,64,0) に金ブロックを配置。","color":"green"}]
