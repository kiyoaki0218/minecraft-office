# Step 2-1: テスト用ICカード配布（cc_role=4: Security）
# 実行方法: /function corp_campus:give_card_4
scoreboard players set @s cc_role 4
scoreboard players set @s cc_credit 1000
scoreboard players set @s cc_jailed 0
give @s minecraft:paper[minecraft:custom_data={cc_card:true,role_level:4,role_name:"Security",owner:"MVP_TEST",room_id:0,issued_day:1},minecraft:item_name={text:"ICカード [Security]",color:"red",italic:false}],minecraft:custom_model_data={strings:["ic_card_sec"]}] 1
title @s actionbar [{"text":"ICカード付与: ","color":"gray"},{"text":"Security","color":"red","bold":true},{"text":" / 残高 ","color":"gray"},{"score":{"name":"@s","objective":"cc_credit"},"color":"yellow"},{"text":" CR","color":"yellow"}]
