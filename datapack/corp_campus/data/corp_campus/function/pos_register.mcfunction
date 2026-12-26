# Step 2-2: コンビニPOSレジ (45..47, 65, 2) 決済トリガー
# tick.mcfunction から毎tick実行する
# プレートに乗った瞬間だけ1回処理する（cc_pos_ready タグ = 次に乗ったら購入できる状態）

# 1. プレートに乗っていないプレイヤーへタグを戻す（一度降りると次の購入が可能になる）
execute as @a[tag=!cc_pos_ready] at @s unless block ~ ~ ~ minecraft:heavy_weighted_pressure_plate[powered=true] run tag @s add cc_pos_ready

# 2. プレートに乗ったプレイヤーを購入処理へ（足元 Y=65 が押された感圧プレート）
execute as @a[tag=cc_pos_ready] at @s if block ~ ~ ~ minecraft:heavy_weighted_pressure_plate[powered=true] run function corp_campus:pos_buy
