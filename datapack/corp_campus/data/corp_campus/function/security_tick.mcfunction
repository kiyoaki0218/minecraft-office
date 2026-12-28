# Step 2-4 / Step 4-6: 不法侵入警報 → 独房収監 → 監視室での解除ループ
# 呼び出し: tick.mcfunction から毎tick実行する
# D2-LOCK-* は tools/phase4/gen_security.py の登録リストとマーカー (cc_d2_lock / cc_d2_<id>) で統一管理する

# --- 1. 立入禁止扉 (56,65,19) への不法侵入検知 (cc_role < 4) ---
# まだタイマーが動いておらず、未収監のプレイヤーが進入した場合に発報
execute as @a[x=55,y=65,z=18,dx=2,dy=2,dz=2,scores={cc_role=..3,cc_jailed=0,cc_jail_timer=0}] run scoreboard players set #global cc_alert 2
execute as @a[x=55,y=65,z=18,dx=2,dy=2,dz=2,scores={cc_role=..3,cc_jailed=0,cc_jail_timer=0}] run scoreboard players add #global cc_log_seq 1
execute as @a[x=55,y=65,z=18,dx=2,dy=2,dz=2,scores={cc_role=..3,cc_jailed=0,cc_jail_timer=0}] run playsound minecraft:block.note_block.pling master @a ~ ~ ~ 1 0.5
execute as @a[x=55,y=65,z=18,dx=2,dy=2,dz=2,scores={cc_role=..3,cc_jailed=0,cc_jail_timer=0}] run tellraw @a [{"text":"[警報] ","color":"red","bold":true},{"selector":"@s","color":"yellow"},{"text":" が立入禁止区画 (56,65,19) に不法侵入しました！3秒後にD棟B2F独房Aへ転送します。","color":"red"}]
execute as @a[x=55,y=65,z=18,dx=2,dy=2,dz=2,scores={cc_role=..3,cc_jailed=0,cc_jail_timer=0}] run scoreboard players set @s cc_jail_timer 60

# --- 2. 収監タイマーの減算 ---
scoreboard players remove @a[scores={cc_jail_timer=2..}] cc_jail_timer 1

# --- 3. タイマーが1になったら D棟B2F独房A (12,49,50) へ転送＆収監 ---
# D2-LOCK-A は統一制御関数で閉鎖する
execute as @a[scores={cc_jail_timer=1}] run function corp_campus:d2_lock_A_close
execute as @a[scores={cc_jail_timer=1}] run playsound minecraft:block.iron_door.close master @s ~ ~ ~ 1 0.8
execute as @a[scores={cc_jail_timer=1}] run tp @s 12.5 49.0 50.5
execute as @a[scores={cc_jail_timer=1}] run scoreboard players set @s cc_jailed 1
execute as @a[scores={cc_jail_timer=1}] run tellraw @s [{"text":"[保安] ","color":"dark_red","bold":true},{"text":"D棟B2F独房Aに収監されました。監視室端末 (16,57,48) で解除できます。","color":"red"}]
execute as @a[scores={cc_jail_timer=1}] run scoreboard players set @s cc_jail_timer 0

# --- 4. 監視室端末 (16,57,48) 付近で解除を実行 ---
# 端末に近づいた瞬間（一度離れるまで再発動しない）
execute as @a[x=15,y=57,z=47,dx=2,dy=2,dz=2,tag=!cc_reset_ready] if score #global cc_alert matches 2 run function corp_campus:security_reset
execute as @a[x=15,y=57,z=47,dx=2,dy=2,dz=2,tag=!cc_reset_ready] if entity @a[scores={cc_jailed=1}] run function corp_campus:security_reset
execute as @a[x=15,y=57,z=47,dx=2,dy=2,dz=2] run tag @s add cc_reset_ready
execute as @a[tag=cc_reset_ready] unless entity @s[x=15,y=57,z=47,dx=2,dy=2,dz=2] run tag @s remove cc_reset_ready
