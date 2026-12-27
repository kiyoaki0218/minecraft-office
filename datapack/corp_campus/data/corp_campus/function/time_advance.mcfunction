# Step 4-4: 次の時間帯へ進める (0→1→2→3→0)。非常事態(9)は自動で進まない。
scoreboard players set #timer cc_time_phase 0
execute if score #global cc_time_phase matches 0 run scoreboard players set #global cc_time_phase 1
execute if score #global cc_time_phase matches 1 run scoreboard players set #global cc_time_phase 2
execute if score #global cc_time_phase matches 2 run scoreboard players set #global cc_time_phase 3
execute if score #global cc_time_phase matches 3 run scoreboard players set #global cc_time_phase 0
function corp_campus:time_apply
