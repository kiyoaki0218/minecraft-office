# Step 4-4: 夜 (2) — ホテル・スパ・展望バー・コンビニ
time set 13000
function corp_campus:time_lights_full
playsound minecraft:block.note_block.chime master @a ~ ~ ~ 1 1.0
title @a title [{"text":"夜 (18:00)","color":"gold","bold":true}]
title @a subtitle [{"text":"ホテル・スパ・展望バーの時間帯 — 全照明を点灯","color":"yellow"}]
