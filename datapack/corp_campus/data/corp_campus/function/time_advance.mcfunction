# Step 4-4: 次の時間帯へ進める (0→1→2→3→0)。非常事態(9)は自動で進まない。
# 次の値を #next に入れてから #global へ反映する（連続代入で1回の呼び出しに複数進まないように）。
scoreboard players set #next cc_time_phase 0
execute if score #global cc_time_phase matches 0 run scoreboard players set #next cc_time_phase 1
execute if score #global cc_time_phase matches 1 run scoreboard players set #next cc_time_phase 2
execute if score #global cc_time_phase matches 2 run scoreboard players set #next cc_time_phase 3
execute if score #global cc_time_phase matches 3 run scoreboard players set #next cc_time_phase 0
scoreboard players operation #global cc_time_phase = #next cc_time_phase
scoreboard players set #timer cc_time_phase 0
function corp_campus:time_apply
