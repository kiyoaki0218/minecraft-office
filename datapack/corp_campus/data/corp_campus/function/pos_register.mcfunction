# Step 2-2: コンビニPOSレジ (45..47, 65, 2) 決済トリガー
# tick.mcfunction から毎tick実行する
# プレートに乗った瞬間だけ1回処理する（cc_pos_ready タグ = 次に乗ったら購入できる状態）

# 1. プレートに乗っていないプレイヤーへタグを戻す（一度降りると次の購入が可能になる）
execute as @a[tag=!cc_pos_ready] at @s unless block ~ ~ ~ minecraft:heavy_weighted_pressure_plate run tag @s add cc_pos_ready

# 2. プレートに乗ったプレイヤーを購入処理へ（足元 Y=65 が押された感圧プレート）
# ※26.4 では感圧プレートに powered プロパティが無いため、足元ブロックの種類だけで判定する
# （プレートは床の上の Y=65 にあり、乗ったときだけ足元のブロックがプレートになる）
execute as @a[x=45,y=65,z=2,dx=2,dy=0,dz=0,tag=cc_pos_ready] at @s if block ~ ~ ~ minecraft:heavy_weighted_pressure_plate run function corp_campus:pos_buy
