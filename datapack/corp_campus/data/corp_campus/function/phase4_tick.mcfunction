# Phase 4 (Step 4-2): 毎tick処理の追加分
# door_tick.mcfunction から毎tick呼び出される

# ホテル (Step 4-2): ホテル階 (Y>=92) にプレイヤーがいる時だけ
execute if entity @a[x=40,y=92,z=-32,dx=48,dy=70,dz=64] run function corp_campus:hotel_tick
