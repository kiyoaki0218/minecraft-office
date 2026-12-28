# Step 2-1: テスト用ICカード配布（cc_role=0: Guest）
# 実行方法: /function corp_campus:give_card_0
scoreboard players set @s cc_role 0
scoreboard players set @s cc_credit 1000
scoreboard players set @s cc_jailed 0
give @s minecraft:paper[minecraft:custom_data={cc_card:true,role_level:0,role_name:"Guest",owner:"MVP_TEST",room_id:0,issued_day:1},minecraft:item_name={text:"ICカード [Guest]",color:"gray",italic:false}],minecraft:custom_model_data={strings:["ic_card_guest"]}] 1
title @s actionbar [{"text":"ICカード付与: ","color":"gray"},{"text":"Guest","color":"gray","bold":true},{"text":" / 残高 ","color":"gray"},{"score":{"name":"@s","objective":"cc_credit"},"color":"yellow"},{"text":" CR","color":"yellow"}]
