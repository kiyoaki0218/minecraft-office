# Step 4-2: ホテル フロント受付プレート検知（毎tick・ホテル階にプレイヤーがいる時のみ）
# 呼び出し: phase4_tick.mcfunction

# 0. 空室フラグを1回だけ初期化
execute unless score #hotel_init cc_room_id matches 1 run function corp_campus:hotel_init

# 1. フロントのプレート (チェックイン / チェックアウト) の踏み直し防止
execute as @a[tag=!cc_fd_ready] at @s unless block ~ ~ ~ minecraft:heavy_weighted_pressure_plate run tag @s add cc_fd_ready
execute as @a[x=64,y=93,z=-5,dx=0,dy=0,dz=0,tag=cc_fd_ready] if block 64 93 -5 minecraft:heavy_weighted_pressure_plate run function corp_campus:hotel_checkin
execute as @a[x=62,y=93,z=-5,dx=0,dy=0,dz=0,tag=cc_fd_ready] if block 62 93 -5 minecraft:heavy_weighted_pressure_plate run function corp_campus:hotel_checkout

# 2. 客室扉の開閉判定
function corp_campus:hotel_doors
