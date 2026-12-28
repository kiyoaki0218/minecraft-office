# Step 2-4 / Step 4-6: 警報・収監リセット＆D2-LOCK-* 全ロック開錠
# 監視室端末 (16,57,48) または /function corp_campus:security_reset から実行
# ロックダウン中 (cc_lockdown=1) は警報と扉を解除せず、収監フラグのみ解除する
scoreboard players add #global cc_log_seq 1

# 収監フラグ解除・タイマー初期化
scoreboard players set @a[scores={cc_jailed=1}] cc_jailed 0
scoreboard players set @a[scores={cc_jail_timer=1..}] cc_jail_timer 0

# 通常時のみ警報解除と D2-LOCK-* 全開錠
execute unless score #global cc_lockdown matches 1 run scoreboard players set #global cc_alert 0
execute unless score #global cc_lockdown matches 1 run function corp_campus:d2_locks_open
execute unless score #global cc_lockdown matches 1 as @a at @s run playsound corp_campus:sfx.ui_click master @s ~ ~ ~ 1 1.0
execute unless score #global cc_lockdown matches 1 run tellraw @a [{"text":"[保安] ","color":"green","bold":true},{"text":"警報を解除し、D2-LOCK-A〜E / G1 / EV-01 の扉を開錠しました。","color":"green"}]
execute if score #global cc_lockdown matches 1 run tellraw @a [{"text":"[保安] ","color":"yellow","bold":true},{"text":"収監を解除しました。ロックダウン継続中です（解除は /function corp_campus:time_set_0 など）。","color":"yellow"}]
