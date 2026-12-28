# Step 4-4 / Step 4-6: cc_time_phase に応じて時刻・照明・演出を切り替える
# 非常事態(9)から通常フェーズへ戻った時はロックダウンを解除してから照明を適用する
execute if score #global cc_time_phase matches 9 run function corp_campus:time_phase_9
execute unless score #global cc_time_phase matches 9 if score #global cc_lockdown matches 1 run function corp_campus:lockdown_end
execute if score #global cc_time_phase matches 0 run function corp_campus:time_phase_0
execute if score #global cc_time_phase matches 1 run function corp_campus:time_phase_1
execute if score #global cc_time_phase matches 2 run function corp_campus:time_phase_2
execute if score #global cc_time_phase matches 3 run function corp_campus:time_phase_3
