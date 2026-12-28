# Step 4-6 / Phase A: 警報・ロックダウン中の非常サイレン
# cc_alert=2（不法侵入警報・ロックダウン）の間、全プレイヤーの位置で約7秒周期にループ再生し続ける
# 呼び出し: phase4_tick.mcfunction
execute unless score #global cc_alert matches 2 run scoreboard players set #siren cc_lockdown 0
execute if score #global cc_alert matches 2 unless score #siren cc_lockdown matches 1.. run scoreboard players set #siren cc_lockdown 140
execute if score #global cc_alert matches 2 run scoreboard players add #siren cc_lockdown 1
execute if score #global cc_alert matches 2 if score #siren cc_lockdown matches 141.. as @a at @s run playsound corp_campus:sfx.siren_loop master @s ~ ~ ~ 1 1.0
execute if score #global cc_alert matches 2 if score #siren cc_lockdown matches 141.. run scoreboard players set #siren cc_lockdown 1
