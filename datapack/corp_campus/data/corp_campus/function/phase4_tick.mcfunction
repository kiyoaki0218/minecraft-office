# Phase 4 (Step 4-2 / 4-3 / 4-4 / 4-6): 毎tick処理の追加分
# door_tick.mcfunction から毎tick呼び出される

# ホテル (Step 4-2): ホテル階 (Y>=92) にプレイヤーがいる時だけ
execute if entity @a[x=40,y=92,z=-32,dx=48,dy=70,dz=64] run function corp_campus:hotel_tick

# ホテル契約の期限切れ自動チェックアウト (Step 4-6): 全プレイヤー対象・常時
function corp_campus:hotel_expire_tick

# D棟 新設保安扉 (Step 4-3): D棟にプレイヤーがいる時だけ
execute if entity @a[x=-24,y=48,z=40,dx=48,dy=36,dz=32] run function corp_campus:d_door_tick

# 時間帯サイクル (Step 4-4)
function corp_campus:time_tick

# ロックダウン中のサイレン (Step 4-6)
function corp_campus:lockdown_tick

# 業務クエスト (Step 4-4)
function corp_campus:job_tick
