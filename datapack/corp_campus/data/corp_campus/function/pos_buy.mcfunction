# Step 2-2: コンビニPOSレジ決済（150 CR → 弁当）
# pos_register.mcfunction から、プレートに乗ったプレイヤーに対して実行する

# プレート再トリガー防止（一度降りるまで再購入しない）
tag @s remove cc_pos_ready
tag @s remove cc_pos_ok

# 残高判定（cc_credit が 150 以上なら購入成立タグを付ける）
execute if score @s cc_credit matches 150.. run tag @s add cc_pos_ok

# --- 購入成立: 150 CR 減算 + 弁当付与 + レジ音 ---
execute if entity @s[tag=cc_pos_ok] run scoreboard players remove @s cc_credit 150
execute if entity @s[tag=cc_pos_ok] run scoreboard players add #global cc_log_seq 1
execute if entity @s[tag=cc_pos_ok] run give @s minecraft:rabbit_stew[minecraft:custom_data={cc_bento:true,price:150},minecraft:item_name='{"text":"コンビニ弁当","color":"gold","italic":false}'] 1
execute if entity @s[tag=cc_pos_ok] run playsound minecraft:block.note_block.pling master @s ~ ~ ~ 1 1.8
execute if entity @s[tag=cc_pos_ok] run title @s actionbar [{"text":"[POS] ","color":"gold","bold":true},{"text":"弁当を購入しました（-150 CR / 残高 ","color":"green"},{"score":{"name":"@s","objective":"cc_credit"},"color":"yellow"},{"text":" CR）","color":"green"}]

# --- 残高不足: エラー音 + メッセージ ---
execute unless entity @s[tag=cc_pos_ok] run playsound minecraft:block.note_block.bass master @s ~ ~ ~ 1 0.5
execute unless entity @s[tag=cc_pos_ok] run title @s actionbar [{"text":"[POS] ","color":"gold","bold":true},{"text":"残高が足りません（必要 150 CR / 残高 ","color":"red"},{"score":{"name":"@s","objective":"cc_credit"},"color":"yellow"},{"text":" CR）","color":"red"}]

tag @s remove cc_pos_ok
