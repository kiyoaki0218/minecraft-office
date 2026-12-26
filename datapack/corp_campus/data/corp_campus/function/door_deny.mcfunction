# Step 2-3: 権限扉の拒否通知
# door_tick.mcfunction から、権限のないプレイヤーに対して実行する
# cc_door_cd は警告のクールダウン（40tick ごとに1回だけ警告する）

scoreboard players set @s cc_door_cd 40
playsound minecraft:block.note_block.bass master @s ~ ~ ~ 1 0.5
title @s actionbar [{"text":"[AUTH] ","color":"red","bold":true},{"text":"権限がありません。ICカードをメインハンドに持ち、必要なランクのカードを使ってください。","color":"red"}]
