# Step 4-4: 深夜 (3) — 巡回警備・搬入・裏通路
time set 18000
function corp_campus:time_lights_min
playsound minecraft:block.note_block.bass master @a ~ ~ ~ 1 0.8
title @a title [{"text":"深夜 (0:00)","color":"gold","bold":true}]
title @a subtitle [{"text":"巡回警備・搬入の時間帯 — 最小保安灯のみ","color":"yellow"}]
