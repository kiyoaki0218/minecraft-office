# コネクテッド・キャンパス DataPack ロード処理
# Step 2-1 / Step 4-6: スコアボード初期化（docs/corporate_campus_master_spec.md 第4章）

# --- 1. スコアボード定義（接頭辞 cc_） ---
scoreboard objectives add cc_role dummy {"text":"権限ランク","color":"aqua"}
scoreboard objectives add cc_credit dummy {"text":"クレジット","color":"yellow"}
scoreboard objectives add cc_alert dummy {"text":"警備レベル","color":"red"}
scoreboard objectives add cc_jailed dummy {"text":"収監","color":"dark_red"}
scoreboard objectives add cc_time_phase dummy {"text":"時間帯","color":"gray"}
scoreboard objectives add cc_floor dummy {"text":"フロア","color":"gray"}
scoreboard objectives add cc_room_id dummy {"text":"客室ID","color":"gray"}
scoreboard objectives add cc_room_expire dummy {"text":"客室期限","color":"gray"}
scoreboard objectives add cc_job_status dummy {"text":"業務状態","color":"gray"}
scoreboard objectives add cc_log_seq dummy {"text":"ログ連番","color":"dark_gray"}
scoreboard objectives add cc_door_cd dummy {"text":"警告間隔","color":"dark_gray"}
scoreboard objectives add cc_jail_timer dummy {"text":"収監タイマー","color":"red"}
scoreboard objectives add cc_lockdown dummy {"text":"ロックダウン","color":"dark_red"}

# --- 2. プレイヤーの初期値（未設定のプレイヤーにだけ0を入れる。既存の値は変えない） ---
scoreboard players add @a cc_role 0
scoreboard players add @a cc_credit 0
scoreboard players add @a cc_jailed 0
scoreboard players add @a cc_floor 0
scoreboard players add @a cc_room_id 0
scoreboard players add @a cc_room_expire 0
scoreboard players add @a cc_job_status 0
scoreboard players add @a cc_door_cd 0
scoreboard players add @a cc_jail_timer 0

# --- 3. 全体共通の初期値（偽プレイヤー #global） ---
scoreboard players set #global cc_alert 0
scoreboard players set #global cc_time_phase 0
scoreboard players set #global cc_log_seq 0
scoreboard players set #global cc_lockdown 0
scoreboard players set #siren cc_lockdown 0

# --- 4. Step 4-6: cc_light / D2-LOCK マーカーが無ければ自動配置 ---
execute unless entity @e[type=minecraft:marker,tag=cc_light] run function corp_campus:build_light_markers
execute unless entity @e[type=minecraft:marker,tag=cc_d2_lock] run function corp_campus:d2_locks_build

tellraw @a [{"text":"[CorpCampus] ","color":"gold","bold":true},{"text":"DataPack を読み込みました（スコアボード初期化済み）。ICカードは /function corp_campus:give_card_0 〜 _6、状態確認は /function corp_campus:status。","color":"white"}]
