# Step 4-2: 客室扉の権限違い警告（40tickに1回）
scoreboard players set @s cc_door_cd 40
playsound minecraft:block.note_block.bass master @s ~ ~ ~ 1 0.5
title @s actionbar [{"text":"[HOTEL] ","color":"gold","bold":true},{"text":"この客室のキーではありません（フロントでチェックインしてください）","color":"red"}]
