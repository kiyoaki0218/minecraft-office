# Step 4-4: 朝 (0) — 出勤・開店準備
time set 1000
function corp_campus:time_lights_full
playsound minecraft:block.note_block.pling master @a ~ ~ ~ 1 1.2
title @a title [{"text":"朝 (6:00)","color":"gold","bold":true}]
title @a subtitle [{"text":"出勤・開店準備の時間帯 — 街の照明が点灯します","color":"yellow"}]
