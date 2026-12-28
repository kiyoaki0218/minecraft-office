# Step 4-6: ホテル契約の期限切れ自動チェックアウト (毎tick・全プレイヤー対象)
# 呼び出し: phase4_tick.mcfunction
# 0. 未設定プレイヤーの初期化と、期限未設定の既存契約は 24,000 tick に補完
scoreboard players add @a cc_room_expire 0
execute as @a[scores={cc_room_id=1..,cc_room_expire=0}] run scoreboard players set @s cc_room_expire 24000
# 1. 残り時間を減らす
execute as @a[scores={cc_room_id=1..,cc_room_expire=2..}] run scoreboard players remove @s cc_room_expire 1
# 2. 期限切れ (残り1以下) で自動解放
execute as @a[scores={cc_room_id=1..,cc_room_expire=1}] run function corp_campus:hotel_expire
