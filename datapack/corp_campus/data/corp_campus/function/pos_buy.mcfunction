# Step 2-2: コンビニPOSレジ決済（150 CR → 弁当）
# pos_register.mcfunction から、プレートに乗ったプレイヤーに対して実行する
# メインハンドにICカード（cc_card）を持っていることが必要

# プレート再トリガー防止（一度降りるまで再購入しない）
tag @s remove cc_pos_ready
tag @s remove cc_pos_ok
tag @s remove cc_pos_card

# ICカード判定（メインハンドに cc_card 付きの紙を持っているか）
execute if items entity @s weapon.mainhand minecraft:paper[minecraft:custom_data~{cc_card:true}] run tag @s add cc_pos_card

# 残高判定（カードあり かつ cc_credit が 150 以上なら購入成立タグを付ける）
execute if entity @s[tag=cc_pos_card] if score @s cc_credit matches 150.. run tag @s add cc_pos_ok

# --- 購入成立: 150 CR 減算 + 弁当付与 + レジ音 ---
execute if entity @s[tag=cc_pos_ok] run scoreboard players remove @s cc_credit 150
execute if entity @s[tag=cc_pos_ok] run scoreboard players add #global cc_log_seq 1
execute if entity @s[tag=cc_pos_ok] run give @s minecraft:rabbit_stew[minecraft:custom_data={cc_bento:true,price:150},minecraft:item_name={text:"コンビニ弁当",color:"gold",italic:false},minecraft:custom_model_data={strings:["bento"]}] 1
execute if entity @s[tag=cc_pos_ok] run playsound corp_campus:sfx.ui_click master @s ~ ~ ~ 1 1.0
execute if entity @s[tag=cc_pos_ok] run title @s actionbar [{"text":"[POS] ","color":"gold","bold":true},{"text":"弁当を購入しました（-150 CR / 残高 ","color":"green"},{"score":{"name":"@s","objective":"cc_credit"},"color":"yellow"},{"text":" CR）","color":"green"}]

# --- カードを持っていない ---
execute unless entity @s[tag=cc_pos_card] run playsound corp_campus:sfx.card_deny master @s ~ ~ ~ 1 0.5
execute unless entity @s[tag=cc_pos_card] run title @s actionbar [{"text":"[POS] ","color":"gold","bold":true},{"text":"ICカードをメインハンドに持ってください","color":"red"}]

# --- カードはあるが残高不足 ---
execute if entity @s[tag=cc_pos_card] unless entity @s[tag=cc_pos_ok] run playsound corp_campus:sfx.card_deny master @s ~ ~ ~ 1 0.5
execute if entity @s[tag=cc_pos_card] unless entity @s[tag=cc_pos_ok] run title @s actionbar [{"text":"[POS] ","color":"gold","bold":true},{"text":"残高が足りません（必要 150 CR / 残高 ","color":"red"},{"score":{"name":"@s","objective":"cc_credit"},"color":"yellow"},{"text":" CR）","color":"red"}]

tag @s remove cc_pos_ok
tag @s remove cc_pos_card
