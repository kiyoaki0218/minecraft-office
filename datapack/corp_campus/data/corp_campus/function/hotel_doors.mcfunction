# Step 4-2: ホテル客室扉の開閉判定（cc_room_id 一致 + Hotel Guest以上 + カード）
# 呼び出し: hotel_tick.mcfunction
# room 501
execute if entity @a[x=45,y=93,z=-26,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=501}] if block 46 93 -25 minecraft:iron_door[open=false] run setblock 46 93 -25 minecraft:iron_door[facing=south,half=lower,hinge=left,open=true]
execute if entity @a[x=45,y=93,z=-26,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=501}] if block 46 94 -25 minecraft:iron_door[open=false] run setblock 46 94 -25 minecraft:iron_door[facing=south,half=upper,hinge=left,open=true]
execute unless entity @a[x=45,y=93,z=-26,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=501}] if block 46 93 -25 minecraft:iron_door[open=true] run setblock 46 93 -25 minecraft:iron_door[facing=south,half=lower,hinge=left,open=false]
execute unless entity @a[x=45,y=93,z=-26,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=501}] if block 46 94 -25 minecraft:iron_door[open=true] run setblock 46 94 -25 minecraft:iron_door[facing=south,half=upper,hinge=left,open=false]
execute as @a[x=45,y=93,z=-26,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..}] unless entity @s[scores={cc_room_id=501}] unless score @s cc_door_cd matches 1.. run function corp_campus:hotel_deny
# room 502
execute if entity @a[x=57,y=93,z=-26,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=502}] if block 58 93 -25 minecraft:iron_door[open=false] run setblock 58 93 -25 minecraft:iron_door[facing=south,half=lower,hinge=left,open=true]
execute if entity @a[x=57,y=93,z=-26,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=502}] if block 58 94 -25 minecraft:iron_door[open=false] run setblock 58 94 -25 minecraft:iron_door[facing=south,half=upper,hinge=left,open=true]
execute unless entity @a[x=57,y=93,z=-26,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=502}] if block 58 93 -25 minecraft:iron_door[open=true] run setblock 58 93 -25 minecraft:iron_door[facing=south,half=lower,hinge=left,open=false]
execute unless entity @a[x=57,y=93,z=-26,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=502}] if block 58 94 -25 minecraft:iron_door[open=true] run setblock 58 94 -25 minecraft:iron_door[facing=south,half=upper,hinge=left,open=false]
execute as @a[x=57,y=93,z=-26,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..}] unless entity @s[scores={cc_room_id=502}] unless score @s cc_door_cd matches 1.. run function corp_campus:hotel_deny
# room 503
execute if entity @a[x=70,y=93,z=-26,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=503}] if block 71 93 -25 minecraft:iron_door[open=false] run setblock 71 93 -25 minecraft:iron_door[facing=south,half=lower,hinge=left,open=true]
execute if entity @a[x=70,y=93,z=-26,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=503}] if block 71 94 -25 minecraft:iron_door[open=false] run setblock 71 94 -25 minecraft:iron_door[facing=south,half=upper,hinge=left,open=true]
execute unless entity @a[x=70,y=93,z=-26,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=503}] if block 71 93 -25 minecraft:iron_door[open=true] run setblock 71 93 -25 minecraft:iron_door[facing=south,half=lower,hinge=left,open=false]
execute unless entity @a[x=70,y=93,z=-26,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=503}] if block 71 94 -25 minecraft:iron_door[open=true] run setblock 71 94 -25 minecraft:iron_door[facing=south,half=upper,hinge=left,open=false]
execute as @a[x=70,y=93,z=-26,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..}] unless entity @s[scores={cc_room_id=503}] unless score @s cc_door_cd matches 1.. run function corp_campus:hotel_deny
# room 504
execute if entity @a[x=46,y=93,z=24,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=504}] if block 47 93 25 minecraft:iron_door[open=false] run setblock 47 93 25 minecraft:iron_door[facing=north,half=lower,hinge=left,open=true]
execute if entity @a[x=46,y=93,z=24,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=504}] if block 47 94 25 minecraft:iron_door[open=false] run setblock 47 94 25 minecraft:iron_door[facing=north,half=upper,hinge=left,open=true]
execute unless entity @a[x=46,y=93,z=24,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=504}] if block 47 93 25 minecraft:iron_door[open=true] run setblock 47 93 25 minecraft:iron_door[facing=north,half=lower,hinge=left,open=false]
execute unless entity @a[x=46,y=93,z=24,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=504}] if block 47 94 25 minecraft:iron_door[open=true] run setblock 47 94 25 minecraft:iron_door[facing=north,half=upper,hinge=left,open=false]
execute as @a[x=46,y=93,z=24,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..}] unless entity @s[scores={cc_room_id=504}] unless score @s cc_door_cd matches 1.. run function corp_campus:hotel_deny
# room 505
execute if entity @a[x=59,y=93,z=24,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=505}] if block 60 93 25 minecraft:iron_door[open=false] run setblock 60 93 25 minecraft:iron_door[facing=north,half=lower,hinge=left,open=true]
execute if entity @a[x=59,y=93,z=24,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=505}] if block 60 94 25 minecraft:iron_door[open=false] run setblock 60 94 25 minecraft:iron_door[facing=north,half=upper,hinge=left,open=true]
execute unless entity @a[x=59,y=93,z=24,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=505}] if block 60 93 25 minecraft:iron_door[open=true] run setblock 60 93 25 minecraft:iron_door[facing=north,half=lower,hinge=left,open=false]
execute unless entity @a[x=59,y=93,z=24,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=505}] if block 60 94 25 minecraft:iron_door[open=true] run setblock 60 94 25 minecraft:iron_door[facing=north,half=upper,hinge=left,open=false]
execute as @a[x=59,y=93,z=24,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..}] unless entity @s[scores={cc_room_id=505}] unless score @s cc_door_cd matches 1.. run function corp_campus:hotel_deny
# room 506
execute if entity @a[x=71,y=93,z=24,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=506}] if block 72 93 25 minecraft:iron_door[open=false] run setblock 72 93 25 minecraft:iron_door[facing=north,half=lower,hinge=left,open=true]
execute if entity @a[x=71,y=93,z=24,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=506}] if block 72 94 25 minecraft:iron_door[open=false] run setblock 72 94 25 minecraft:iron_door[facing=north,half=upper,hinge=left,open=true]
execute unless entity @a[x=71,y=93,z=24,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=506}] if block 72 93 25 minecraft:iron_door[open=true] run setblock 72 93 25 minecraft:iron_door[facing=north,half=lower,hinge=left,open=false]
execute unless entity @a[x=71,y=93,z=24,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=506}] if block 72 94 25 minecraft:iron_door[open=true] run setblock 72 94 25 minecraft:iron_door[facing=north,half=upper,hinge=left,open=false]
execute as @a[x=71,y=93,z=24,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..}] unless entity @s[scores={cc_room_id=506}] unless score @s cc_door_cd matches 1.. run function corp_campus:hotel_deny
# room 601
execute if entity @a[x=45,y=99,z=-26,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=601}] if block 46 99 -25 minecraft:iron_door[open=false] run setblock 46 99 -25 minecraft:iron_door[facing=south,half=lower,hinge=left,open=true]
execute if entity @a[x=45,y=99,z=-26,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=601}] if block 46 100 -25 minecraft:iron_door[open=false] run setblock 46 100 -25 minecraft:iron_door[facing=south,half=upper,hinge=left,open=true]
execute unless entity @a[x=45,y=99,z=-26,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=601}] if block 46 99 -25 minecraft:iron_door[open=true] run setblock 46 99 -25 minecraft:iron_door[facing=south,half=lower,hinge=left,open=false]
execute unless entity @a[x=45,y=99,z=-26,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=601}] if block 46 100 -25 minecraft:iron_door[open=true] run setblock 46 100 -25 minecraft:iron_door[facing=south,half=upper,hinge=left,open=false]
execute as @a[x=45,y=99,z=-26,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..}] unless entity @s[scores={cc_room_id=601}] unless score @s cc_door_cd matches 1.. run function corp_campus:hotel_deny
# room 602
execute if entity @a[x=57,y=99,z=-26,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=602}] if block 58 99 -25 minecraft:iron_door[open=false] run setblock 58 99 -25 minecraft:iron_door[facing=south,half=lower,hinge=left,open=true]
execute if entity @a[x=57,y=99,z=-26,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=602}] if block 58 100 -25 minecraft:iron_door[open=false] run setblock 58 100 -25 minecraft:iron_door[facing=south,half=upper,hinge=left,open=true]
execute unless entity @a[x=57,y=99,z=-26,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=602}] if block 58 99 -25 minecraft:iron_door[open=true] run setblock 58 99 -25 minecraft:iron_door[facing=south,half=lower,hinge=left,open=false]
execute unless entity @a[x=57,y=99,z=-26,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=602}] if block 58 100 -25 minecraft:iron_door[open=true] run setblock 58 100 -25 minecraft:iron_door[facing=south,half=upper,hinge=left,open=false]
execute as @a[x=57,y=99,z=-26,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..}] unless entity @s[scores={cc_room_id=602}] unless score @s cc_door_cd matches 1.. run function corp_campus:hotel_deny
# room 603
execute if entity @a[x=70,y=99,z=-26,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=603}] if block 71 99 -25 minecraft:iron_door[open=false] run setblock 71 99 -25 minecraft:iron_door[facing=south,half=lower,hinge=left,open=true]
execute if entity @a[x=70,y=99,z=-26,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=603}] if block 71 100 -25 minecraft:iron_door[open=false] run setblock 71 100 -25 minecraft:iron_door[facing=south,half=upper,hinge=left,open=true]
execute unless entity @a[x=70,y=99,z=-26,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=603}] if block 71 99 -25 minecraft:iron_door[open=true] run setblock 71 99 -25 minecraft:iron_door[facing=south,half=lower,hinge=left,open=false]
execute unless entity @a[x=70,y=99,z=-26,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=603}] if block 71 100 -25 minecraft:iron_door[open=true] run setblock 71 100 -25 minecraft:iron_door[facing=south,half=upper,hinge=left,open=false]
execute as @a[x=70,y=99,z=-26,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..}] unless entity @s[scores={cc_room_id=603}] unless score @s cc_door_cd matches 1.. run function corp_campus:hotel_deny
# room 604
execute if entity @a[x=46,y=99,z=24,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=604}] if block 47 99 25 minecraft:iron_door[open=false] run setblock 47 99 25 minecraft:iron_door[facing=north,half=lower,hinge=left,open=true]
execute if entity @a[x=46,y=99,z=24,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=604}] if block 47 100 25 minecraft:iron_door[open=false] run setblock 47 100 25 minecraft:iron_door[facing=north,half=upper,hinge=left,open=true]
execute unless entity @a[x=46,y=99,z=24,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=604}] if block 47 99 25 minecraft:iron_door[open=true] run setblock 47 99 25 minecraft:iron_door[facing=north,half=lower,hinge=left,open=false]
execute unless entity @a[x=46,y=99,z=24,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=604}] if block 47 100 25 minecraft:iron_door[open=true] run setblock 47 100 25 minecraft:iron_door[facing=north,half=upper,hinge=left,open=false]
execute as @a[x=46,y=99,z=24,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..}] unless entity @s[scores={cc_room_id=604}] unless score @s cc_door_cd matches 1.. run function corp_campus:hotel_deny
# room 605
execute if entity @a[x=59,y=99,z=24,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=605}] if block 60 99 25 minecraft:iron_door[open=false] run setblock 60 99 25 minecraft:iron_door[facing=north,half=lower,hinge=left,open=true]
execute if entity @a[x=59,y=99,z=24,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=605}] if block 60 100 25 minecraft:iron_door[open=false] run setblock 60 100 25 minecraft:iron_door[facing=north,half=upper,hinge=left,open=true]
execute unless entity @a[x=59,y=99,z=24,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=605}] if block 60 99 25 minecraft:iron_door[open=true] run setblock 60 99 25 minecraft:iron_door[facing=north,half=lower,hinge=left,open=false]
execute unless entity @a[x=59,y=99,z=24,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=605}] if block 60 100 25 minecraft:iron_door[open=true] run setblock 60 100 25 minecraft:iron_door[facing=north,half=upper,hinge=left,open=false]
execute as @a[x=59,y=99,z=24,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..}] unless entity @s[scores={cc_room_id=605}] unless score @s cc_door_cd matches 1.. run function corp_campus:hotel_deny
# room 606
execute if entity @a[x=71,y=99,z=24,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=606}] if block 72 99 25 minecraft:iron_door[open=false] run setblock 72 99 25 minecraft:iron_door[facing=north,half=lower,hinge=left,open=true]
execute if entity @a[x=71,y=99,z=24,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=606}] if block 72 100 25 minecraft:iron_door[open=false] run setblock 72 100 25 minecraft:iron_door[facing=north,half=upper,hinge=left,open=true]
execute unless entity @a[x=71,y=99,z=24,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=606}] if block 72 99 25 minecraft:iron_door[open=true] run setblock 72 99 25 minecraft:iron_door[facing=north,half=lower,hinge=left,open=false]
execute unless entity @a[x=71,y=99,z=24,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=606}] if block 72 100 25 minecraft:iron_door[open=true] run setblock 72 100 25 minecraft:iron_door[facing=north,half=upper,hinge=left,open=false]
execute as @a[x=71,y=99,z=24,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..}] unless entity @s[scores={cc_room_id=606}] unless score @s cc_door_cd matches 1.. run function corp_campus:hotel_deny
# room 607
execute if entity @a[x=49,y=99,z=-4,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=607}] if block 50 99 -3 minecraft:iron_door[open=false] run setblock 50 99 -3 minecraft:iron_door[facing=south,half=lower,hinge=left,open=true]
execute if entity @a[x=49,y=99,z=-4,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=607}] if block 50 100 -3 minecraft:iron_door[open=false] run setblock 50 100 -3 minecraft:iron_door[facing=south,half=upper,hinge=left,open=true]
execute unless entity @a[x=49,y=99,z=-4,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=607}] if block 50 99 -3 minecraft:iron_door[open=true] run setblock 50 99 -3 minecraft:iron_door[facing=south,half=lower,hinge=left,open=false]
execute unless entity @a[x=49,y=99,z=-4,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=607}] if block 50 100 -3 minecraft:iron_door[open=true] run setblock 50 100 -3 minecraft:iron_door[facing=south,half=upper,hinge=left,open=false]
execute as @a[x=49,y=99,z=-4,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..}] unless entity @s[scores={cc_room_id=607}] unless score @s cc_door_cd matches 1.. run function corp_campus:hotel_deny
# room 608
execute if entity @a[x=60,y=99,z=-4,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=608}] if block 61 99 -3 minecraft:iron_door[open=false] run setblock 61 99 -3 minecraft:iron_door[facing=south,half=lower,hinge=left,open=true]
execute if entity @a[x=60,y=99,z=-4,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=608}] if block 61 100 -3 minecraft:iron_door[open=false] run setblock 61 100 -3 minecraft:iron_door[facing=south,half=upper,hinge=left,open=true]
execute unless entity @a[x=60,y=99,z=-4,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=608}] if block 61 99 -3 minecraft:iron_door[open=true] run setblock 61 99 -3 minecraft:iron_door[facing=south,half=lower,hinge=left,open=false]
execute unless entity @a[x=60,y=99,z=-4,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=608}] if block 61 100 -3 minecraft:iron_door[open=true] run setblock 61 100 -3 minecraft:iron_door[facing=south,half=upper,hinge=left,open=false]
execute as @a[x=60,y=99,z=-4,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..}] unless entity @s[scores={cc_room_id=608}] unless score @s cc_door_cd matches 1.. run function corp_campus:hotel_deny
# room 609
execute if entity @a[x=71,y=99,z=-4,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=609}] if block 72 99 -3 minecraft:iron_door[open=false] run setblock 72 99 -3 minecraft:iron_door[facing=south,half=lower,hinge=left,open=true]
execute if entity @a[x=71,y=99,z=-4,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=609}] if block 72 100 -3 minecraft:iron_door[open=false] run setblock 72 100 -3 minecraft:iron_door[facing=south,half=upper,hinge=left,open=true]
execute unless entity @a[x=71,y=99,z=-4,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=609}] if block 72 99 -3 minecraft:iron_door[open=true] run setblock 72 99 -3 minecraft:iron_door[facing=south,half=lower,hinge=left,open=false]
execute unless entity @a[x=71,y=99,z=-4,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=609}] if block 72 100 -3 minecraft:iron_door[open=true] run setblock 72 100 -3 minecraft:iron_door[facing=south,half=upper,hinge=left,open=false]
execute as @a[x=71,y=99,z=-4,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..}] unless entity @s[scores={cc_room_id=609}] unless score @s cc_door_cd matches 1.. run function corp_campus:hotel_deny
# room 610
execute if entity @a[x=49,y=99,z=1,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=610}] if block 50 99 2 minecraft:iron_door[open=false] run setblock 50 99 2 minecraft:iron_door[facing=north,half=lower,hinge=left,open=true]
execute if entity @a[x=49,y=99,z=1,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=610}] if block 50 100 2 minecraft:iron_door[open=false] run setblock 50 100 2 minecraft:iron_door[facing=north,half=upper,hinge=left,open=true]
execute unless entity @a[x=49,y=99,z=1,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=610}] if block 50 99 2 minecraft:iron_door[open=true] run setblock 50 99 2 minecraft:iron_door[facing=north,half=lower,hinge=left,open=false]
execute unless entity @a[x=49,y=99,z=1,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=610}] if block 50 100 2 minecraft:iron_door[open=true] run setblock 50 100 2 minecraft:iron_door[facing=north,half=upper,hinge=left,open=false]
execute as @a[x=49,y=99,z=1,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..}] unless entity @s[scores={cc_room_id=610}] unless score @s cc_door_cd matches 1.. run function corp_campus:hotel_deny
# room 611
execute if entity @a[x=60,y=99,z=1,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=611}] if block 61 99 2 minecraft:iron_door[open=false] run setblock 61 99 2 minecraft:iron_door[facing=north,half=lower,hinge=left,open=true]
execute if entity @a[x=60,y=99,z=1,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=611}] if block 61 100 2 minecraft:iron_door[open=false] run setblock 61 100 2 minecraft:iron_door[facing=north,half=upper,hinge=left,open=true]
execute unless entity @a[x=60,y=99,z=1,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=611}] if block 61 99 2 minecraft:iron_door[open=true] run setblock 61 99 2 minecraft:iron_door[facing=north,half=lower,hinge=left,open=false]
execute unless entity @a[x=60,y=99,z=1,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=611}] if block 61 100 2 minecraft:iron_door[open=true] run setblock 61 100 2 minecraft:iron_door[facing=north,half=upper,hinge=left,open=false]
execute as @a[x=60,y=99,z=1,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..}] unless entity @s[scores={cc_room_id=611}] unless score @s cc_door_cd matches 1.. run function corp_campus:hotel_deny
# room 612
execute if entity @a[x=71,y=99,z=1,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=612}] if block 72 99 2 minecraft:iron_door[open=false] run setblock 72 99 2 minecraft:iron_door[facing=north,half=lower,hinge=left,open=true]
execute if entity @a[x=71,y=99,z=1,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=612}] if block 72 100 2 minecraft:iron_door[open=false] run setblock 72 100 2 minecraft:iron_door[facing=north,half=upper,hinge=left,open=true]
execute unless entity @a[x=71,y=99,z=1,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=612}] if block 72 99 2 minecraft:iron_door[open=true] run setblock 72 99 2 minecraft:iron_door[facing=north,half=lower,hinge=left,open=false]
execute unless entity @a[x=71,y=99,z=1,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=612}] if block 72 100 2 minecraft:iron_door[open=true] run setblock 72 100 2 minecraft:iron_door[facing=north,half=upper,hinge=left,open=false]
execute as @a[x=71,y=99,z=1,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..}] unless entity @s[scores={cc_room_id=612}] unless score @s cc_door_cd matches 1.. run function corp_campus:hotel_deny
# room 701
execute if entity @a[x=45,y=105,z=-26,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=701}] if block 46 105 -25 minecraft:iron_door[open=false] run setblock 46 105 -25 minecraft:iron_door[facing=south,half=lower,hinge=left,open=true]
execute if entity @a[x=45,y=105,z=-26,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=701}] if block 46 106 -25 minecraft:iron_door[open=false] run setblock 46 106 -25 minecraft:iron_door[facing=south,half=upper,hinge=left,open=true]
execute unless entity @a[x=45,y=105,z=-26,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=701}] if block 46 105 -25 minecraft:iron_door[open=true] run setblock 46 105 -25 minecraft:iron_door[facing=south,half=lower,hinge=left,open=false]
execute unless entity @a[x=45,y=105,z=-26,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=701}] if block 46 106 -25 minecraft:iron_door[open=true] run setblock 46 106 -25 minecraft:iron_door[facing=south,half=upper,hinge=left,open=false]
execute as @a[x=45,y=105,z=-26,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..}] unless entity @s[scores={cc_room_id=701}] unless score @s cc_door_cd matches 1.. run function corp_campus:hotel_deny
# room 702
execute if entity @a[x=57,y=105,z=-26,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=702}] if block 58 105 -25 minecraft:iron_door[open=false] run setblock 58 105 -25 minecraft:iron_door[facing=south,half=lower,hinge=left,open=true]
execute if entity @a[x=57,y=105,z=-26,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=702}] if block 58 106 -25 minecraft:iron_door[open=false] run setblock 58 106 -25 minecraft:iron_door[facing=south,half=upper,hinge=left,open=true]
execute unless entity @a[x=57,y=105,z=-26,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=702}] if block 58 105 -25 minecraft:iron_door[open=true] run setblock 58 105 -25 minecraft:iron_door[facing=south,half=lower,hinge=left,open=false]
execute unless entity @a[x=57,y=105,z=-26,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=702}] if block 58 106 -25 minecraft:iron_door[open=true] run setblock 58 106 -25 minecraft:iron_door[facing=south,half=upper,hinge=left,open=false]
execute as @a[x=57,y=105,z=-26,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..}] unless entity @s[scores={cc_room_id=702}] unless score @s cc_door_cd matches 1.. run function corp_campus:hotel_deny
# room 703
execute if entity @a[x=70,y=105,z=-26,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=703}] if block 71 105 -25 minecraft:iron_door[open=false] run setblock 71 105 -25 minecraft:iron_door[facing=south,half=lower,hinge=left,open=true]
execute if entity @a[x=70,y=105,z=-26,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=703}] if block 71 106 -25 minecraft:iron_door[open=false] run setblock 71 106 -25 minecraft:iron_door[facing=south,half=upper,hinge=left,open=true]
execute unless entity @a[x=70,y=105,z=-26,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=703}] if block 71 105 -25 minecraft:iron_door[open=true] run setblock 71 105 -25 minecraft:iron_door[facing=south,half=lower,hinge=left,open=false]
execute unless entity @a[x=70,y=105,z=-26,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=703}] if block 71 106 -25 minecraft:iron_door[open=true] run setblock 71 106 -25 minecraft:iron_door[facing=south,half=upper,hinge=left,open=false]
execute as @a[x=70,y=105,z=-26,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..}] unless entity @s[scores={cc_room_id=703}] unless score @s cc_door_cd matches 1.. run function corp_campus:hotel_deny
# room 704
execute if entity @a[x=46,y=105,z=24,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=704}] if block 47 105 25 minecraft:iron_door[open=false] run setblock 47 105 25 minecraft:iron_door[facing=north,half=lower,hinge=left,open=true]
execute if entity @a[x=46,y=105,z=24,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=704}] if block 47 106 25 minecraft:iron_door[open=false] run setblock 47 106 25 minecraft:iron_door[facing=north,half=upper,hinge=left,open=true]
execute unless entity @a[x=46,y=105,z=24,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=704}] if block 47 105 25 minecraft:iron_door[open=true] run setblock 47 105 25 minecraft:iron_door[facing=north,half=lower,hinge=left,open=false]
execute unless entity @a[x=46,y=105,z=24,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=704}] if block 47 106 25 minecraft:iron_door[open=true] run setblock 47 106 25 minecraft:iron_door[facing=north,half=upper,hinge=left,open=false]
execute as @a[x=46,y=105,z=24,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..}] unless entity @s[scores={cc_room_id=704}] unless score @s cc_door_cd matches 1.. run function corp_campus:hotel_deny
# room 705
execute if entity @a[x=59,y=105,z=24,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=705}] if block 60 105 25 minecraft:iron_door[open=false] run setblock 60 105 25 minecraft:iron_door[facing=north,half=lower,hinge=left,open=true]
execute if entity @a[x=59,y=105,z=24,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=705}] if block 60 106 25 minecraft:iron_door[open=false] run setblock 60 106 25 minecraft:iron_door[facing=north,half=upper,hinge=left,open=true]
execute unless entity @a[x=59,y=105,z=24,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=705}] if block 60 105 25 minecraft:iron_door[open=true] run setblock 60 105 25 minecraft:iron_door[facing=north,half=lower,hinge=left,open=false]
execute unless entity @a[x=59,y=105,z=24,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=705}] if block 60 106 25 minecraft:iron_door[open=true] run setblock 60 106 25 minecraft:iron_door[facing=north,half=upper,hinge=left,open=false]
execute as @a[x=59,y=105,z=24,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..}] unless entity @s[scores={cc_room_id=705}] unless score @s cc_door_cd matches 1.. run function corp_campus:hotel_deny
# room 706
execute if entity @a[x=71,y=105,z=24,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=706}] if block 72 105 25 minecraft:iron_door[open=false] run setblock 72 105 25 minecraft:iron_door[facing=north,half=lower,hinge=left,open=true]
execute if entity @a[x=71,y=105,z=24,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=706}] if block 72 106 25 minecraft:iron_door[open=false] run setblock 72 106 25 minecraft:iron_door[facing=north,half=upper,hinge=left,open=true]
execute unless entity @a[x=71,y=105,z=24,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=706}] if block 72 105 25 minecraft:iron_door[open=true] run setblock 72 105 25 minecraft:iron_door[facing=north,half=lower,hinge=left,open=false]
execute unless entity @a[x=71,y=105,z=24,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=706}] if block 72 106 25 minecraft:iron_door[open=true] run setblock 72 106 25 minecraft:iron_door[facing=north,half=upper,hinge=left,open=false]
execute as @a[x=71,y=105,z=24,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..}] unless entity @s[scores={cc_room_id=706}] unless score @s cc_door_cd matches 1.. run function corp_campus:hotel_deny
# room 707
execute if entity @a[x=49,y=105,z=-4,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=707}] if block 50 105 -3 minecraft:iron_door[open=false] run setblock 50 105 -3 minecraft:iron_door[facing=south,half=lower,hinge=left,open=true]
execute if entity @a[x=49,y=105,z=-4,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=707}] if block 50 106 -3 minecraft:iron_door[open=false] run setblock 50 106 -3 minecraft:iron_door[facing=south,half=upper,hinge=left,open=true]
execute unless entity @a[x=49,y=105,z=-4,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=707}] if block 50 105 -3 minecraft:iron_door[open=true] run setblock 50 105 -3 minecraft:iron_door[facing=south,half=lower,hinge=left,open=false]
execute unless entity @a[x=49,y=105,z=-4,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=707}] if block 50 106 -3 minecraft:iron_door[open=true] run setblock 50 106 -3 minecraft:iron_door[facing=south,half=upper,hinge=left,open=false]
execute as @a[x=49,y=105,z=-4,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..}] unless entity @s[scores={cc_room_id=707}] unless score @s cc_door_cd matches 1.. run function corp_campus:hotel_deny
# room 708
execute if entity @a[x=60,y=105,z=-4,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=708}] if block 61 105 -3 minecraft:iron_door[open=false] run setblock 61 105 -3 minecraft:iron_door[facing=south,half=lower,hinge=left,open=true]
execute if entity @a[x=60,y=105,z=-4,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=708}] if block 61 106 -3 minecraft:iron_door[open=false] run setblock 61 106 -3 minecraft:iron_door[facing=south,half=upper,hinge=left,open=true]
execute unless entity @a[x=60,y=105,z=-4,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=708}] if block 61 105 -3 minecraft:iron_door[open=true] run setblock 61 105 -3 minecraft:iron_door[facing=south,half=lower,hinge=left,open=false]
execute unless entity @a[x=60,y=105,z=-4,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=708}] if block 61 106 -3 minecraft:iron_door[open=true] run setblock 61 106 -3 minecraft:iron_door[facing=south,half=upper,hinge=left,open=false]
execute as @a[x=60,y=105,z=-4,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..}] unless entity @s[scores={cc_room_id=708}] unless score @s cc_door_cd matches 1.. run function corp_campus:hotel_deny
# room 709
execute if entity @a[x=71,y=105,z=-4,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=709}] if block 72 105 -3 minecraft:iron_door[open=false] run setblock 72 105 -3 minecraft:iron_door[facing=south,half=lower,hinge=left,open=true]
execute if entity @a[x=71,y=105,z=-4,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=709}] if block 72 106 -3 minecraft:iron_door[open=false] run setblock 72 106 -3 minecraft:iron_door[facing=south,half=upper,hinge=left,open=true]
execute unless entity @a[x=71,y=105,z=-4,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=709}] if block 72 105 -3 minecraft:iron_door[open=true] run setblock 72 105 -3 minecraft:iron_door[facing=south,half=lower,hinge=left,open=false]
execute unless entity @a[x=71,y=105,z=-4,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=709}] if block 72 106 -3 minecraft:iron_door[open=true] run setblock 72 106 -3 minecraft:iron_door[facing=south,half=upper,hinge=left,open=false]
execute as @a[x=71,y=105,z=-4,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..}] unless entity @s[scores={cc_room_id=709}] unless score @s cc_door_cd matches 1.. run function corp_campus:hotel_deny
# room 710
execute if entity @a[x=49,y=105,z=1,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=710}] if block 50 105 2 minecraft:iron_door[open=false] run setblock 50 105 2 minecraft:iron_door[facing=north,half=lower,hinge=left,open=true]
execute if entity @a[x=49,y=105,z=1,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=710}] if block 50 106 2 minecraft:iron_door[open=false] run setblock 50 106 2 minecraft:iron_door[facing=north,half=upper,hinge=left,open=true]
execute unless entity @a[x=49,y=105,z=1,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=710}] if block 50 105 2 minecraft:iron_door[open=true] run setblock 50 105 2 minecraft:iron_door[facing=north,half=lower,hinge=left,open=false]
execute unless entity @a[x=49,y=105,z=1,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=710}] if block 50 106 2 minecraft:iron_door[open=true] run setblock 50 106 2 minecraft:iron_door[facing=north,half=upper,hinge=left,open=false]
execute as @a[x=49,y=105,z=1,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..}] unless entity @s[scores={cc_room_id=710}] unless score @s cc_door_cd matches 1.. run function corp_campus:hotel_deny
# room 711
execute if entity @a[x=60,y=105,z=1,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=711}] if block 61 105 2 minecraft:iron_door[open=false] run setblock 61 105 2 minecraft:iron_door[facing=north,half=lower,hinge=left,open=true]
execute if entity @a[x=60,y=105,z=1,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=711}] if block 61 106 2 minecraft:iron_door[open=false] run setblock 61 106 2 minecraft:iron_door[facing=north,half=upper,hinge=left,open=true]
execute unless entity @a[x=60,y=105,z=1,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=711}] if block 61 105 2 minecraft:iron_door[open=true] run setblock 61 105 2 minecraft:iron_door[facing=north,half=lower,hinge=left,open=false]
execute unless entity @a[x=60,y=105,z=1,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=711}] if block 61 106 2 minecraft:iron_door[open=true] run setblock 61 106 2 minecraft:iron_door[facing=north,half=upper,hinge=left,open=false]
execute as @a[x=60,y=105,z=1,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..}] unless entity @s[scores={cc_room_id=711}] unless score @s cc_door_cd matches 1.. run function corp_campus:hotel_deny
# room 712
execute if entity @a[x=71,y=105,z=1,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=712}] if block 72 105 2 minecraft:iron_door[open=false] run setblock 72 105 2 minecraft:iron_door[facing=north,half=lower,hinge=left,open=true]
execute if entity @a[x=71,y=105,z=1,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=712}] if block 72 106 2 minecraft:iron_door[open=false] run setblock 72 106 2 minecraft:iron_door[facing=north,half=upper,hinge=left,open=true]
execute unless entity @a[x=71,y=105,z=1,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=712}] if block 72 105 2 minecraft:iron_door[open=true] run setblock 72 105 2 minecraft:iron_door[facing=north,half=lower,hinge=left,open=false]
execute unless entity @a[x=71,y=105,z=1,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=712}] if block 72 106 2 minecraft:iron_door[open=true] run setblock 72 106 2 minecraft:iron_door[facing=north,half=upper,hinge=left,open=false]
execute as @a[x=71,y=105,z=1,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..}] unless entity @s[scores={cc_room_id=712}] unless score @s cc_door_cd matches 1.. run function corp_campus:hotel_deny
# room 801
execute if entity @a[x=45,y=111,z=-26,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=801}] if block 46 111 -25 minecraft:iron_door[open=false] run setblock 46 111 -25 minecraft:iron_door[facing=south,half=lower,hinge=left,open=true]
execute if entity @a[x=45,y=111,z=-26,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=801}] if block 46 112 -25 minecraft:iron_door[open=false] run setblock 46 112 -25 minecraft:iron_door[facing=south,half=upper,hinge=left,open=true]
execute unless entity @a[x=45,y=111,z=-26,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=801}] if block 46 111 -25 minecraft:iron_door[open=true] run setblock 46 111 -25 minecraft:iron_door[facing=south,half=lower,hinge=left,open=false]
execute unless entity @a[x=45,y=111,z=-26,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=801}] if block 46 112 -25 minecraft:iron_door[open=true] run setblock 46 112 -25 minecraft:iron_door[facing=south,half=upper,hinge=left,open=false]
execute as @a[x=45,y=111,z=-26,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..}] unless entity @s[scores={cc_room_id=801}] unless score @s cc_door_cd matches 1.. run function corp_campus:hotel_deny
# room 802
execute if entity @a[x=57,y=111,z=-26,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=802}] if block 58 111 -25 minecraft:iron_door[open=false] run setblock 58 111 -25 minecraft:iron_door[facing=south,half=lower,hinge=left,open=true]
execute if entity @a[x=57,y=111,z=-26,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=802}] if block 58 112 -25 minecraft:iron_door[open=false] run setblock 58 112 -25 minecraft:iron_door[facing=south,half=upper,hinge=left,open=true]
execute unless entity @a[x=57,y=111,z=-26,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=802}] if block 58 111 -25 minecraft:iron_door[open=true] run setblock 58 111 -25 minecraft:iron_door[facing=south,half=lower,hinge=left,open=false]
execute unless entity @a[x=57,y=111,z=-26,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=802}] if block 58 112 -25 minecraft:iron_door[open=true] run setblock 58 112 -25 minecraft:iron_door[facing=south,half=upper,hinge=left,open=false]
execute as @a[x=57,y=111,z=-26,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..}] unless entity @s[scores={cc_room_id=802}] unless score @s cc_door_cd matches 1.. run function corp_campus:hotel_deny
# room 803
execute if entity @a[x=70,y=111,z=-26,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=803}] if block 71 111 -25 minecraft:iron_door[open=false] run setblock 71 111 -25 minecraft:iron_door[facing=south,half=lower,hinge=left,open=true]
execute if entity @a[x=70,y=111,z=-26,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=803}] if block 71 112 -25 minecraft:iron_door[open=false] run setblock 71 112 -25 minecraft:iron_door[facing=south,half=upper,hinge=left,open=true]
execute unless entity @a[x=70,y=111,z=-26,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=803}] if block 71 111 -25 minecraft:iron_door[open=true] run setblock 71 111 -25 minecraft:iron_door[facing=south,half=lower,hinge=left,open=false]
execute unless entity @a[x=70,y=111,z=-26,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=803}] if block 71 112 -25 minecraft:iron_door[open=true] run setblock 71 112 -25 minecraft:iron_door[facing=south,half=upper,hinge=left,open=false]
execute as @a[x=70,y=111,z=-26,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..}] unless entity @s[scores={cc_room_id=803}] unless score @s cc_door_cd matches 1.. run function corp_campus:hotel_deny
# room 804
execute if entity @a[x=46,y=111,z=24,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=804}] if block 47 111 25 minecraft:iron_door[open=false] run setblock 47 111 25 minecraft:iron_door[facing=north,half=lower,hinge=left,open=true]
execute if entity @a[x=46,y=111,z=24,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=804}] if block 47 112 25 minecraft:iron_door[open=false] run setblock 47 112 25 minecraft:iron_door[facing=north,half=upper,hinge=left,open=true]
execute unless entity @a[x=46,y=111,z=24,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=804}] if block 47 111 25 minecraft:iron_door[open=true] run setblock 47 111 25 minecraft:iron_door[facing=north,half=lower,hinge=left,open=false]
execute unless entity @a[x=46,y=111,z=24,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=804}] if block 47 112 25 minecraft:iron_door[open=true] run setblock 47 112 25 minecraft:iron_door[facing=north,half=upper,hinge=left,open=false]
execute as @a[x=46,y=111,z=24,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..}] unless entity @s[scores={cc_room_id=804}] unless score @s cc_door_cd matches 1.. run function corp_campus:hotel_deny
# room 805
execute if entity @a[x=59,y=111,z=24,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=805}] if block 60 111 25 minecraft:iron_door[open=false] run setblock 60 111 25 minecraft:iron_door[facing=north,half=lower,hinge=left,open=true]
execute if entity @a[x=59,y=111,z=24,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=805}] if block 60 112 25 minecraft:iron_door[open=false] run setblock 60 112 25 minecraft:iron_door[facing=north,half=upper,hinge=left,open=true]
execute unless entity @a[x=59,y=111,z=24,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=805}] if block 60 111 25 minecraft:iron_door[open=true] run setblock 60 111 25 minecraft:iron_door[facing=north,half=lower,hinge=left,open=false]
execute unless entity @a[x=59,y=111,z=24,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=805}] if block 60 112 25 minecraft:iron_door[open=true] run setblock 60 112 25 minecraft:iron_door[facing=north,half=upper,hinge=left,open=false]
execute as @a[x=59,y=111,z=24,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..}] unless entity @s[scores={cc_room_id=805}] unless score @s cc_door_cd matches 1.. run function corp_campus:hotel_deny
# room 806
execute if entity @a[x=71,y=111,z=24,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=806}] if block 72 111 25 minecraft:iron_door[open=false] run setblock 72 111 25 minecraft:iron_door[facing=north,half=lower,hinge=left,open=true]
execute if entity @a[x=71,y=111,z=24,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=806}] if block 72 112 25 minecraft:iron_door[open=false] run setblock 72 112 25 minecraft:iron_door[facing=north,half=upper,hinge=left,open=true]
execute unless entity @a[x=71,y=111,z=24,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=806}] if block 72 111 25 minecraft:iron_door[open=true] run setblock 72 111 25 minecraft:iron_door[facing=north,half=lower,hinge=left,open=false]
execute unless entity @a[x=71,y=111,z=24,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=806}] if block 72 112 25 minecraft:iron_door[open=true] run setblock 72 112 25 minecraft:iron_door[facing=north,half=upper,hinge=left,open=false]
execute as @a[x=71,y=111,z=24,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..}] unless entity @s[scores={cc_room_id=806}] unless score @s cc_door_cd matches 1.. run function corp_campus:hotel_deny
# room 807
execute if entity @a[x=49,y=111,z=-4,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=807}] if block 50 111 -3 minecraft:iron_door[open=false] run setblock 50 111 -3 minecraft:iron_door[facing=south,half=lower,hinge=left,open=true]
execute if entity @a[x=49,y=111,z=-4,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=807}] if block 50 112 -3 minecraft:iron_door[open=false] run setblock 50 112 -3 minecraft:iron_door[facing=south,half=upper,hinge=left,open=true]
execute unless entity @a[x=49,y=111,z=-4,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=807}] if block 50 111 -3 minecraft:iron_door[open=true] run setblock 50 111 -3 minecraft:iron_door[facing=south,half=lower,hinge=left,open=false]
execute unless entity @a[x=49,y=111,z=-4,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=807}] if block 50 112 -3 minecraft:iron_door[open=true] run setblock 50 112 -3 minecraft:iron_door[facing=south,half=upper,hinge=left,open=false]
execute as @a[x=49,y=111,z=-4,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..}] unless entity @s[scores={cc_room_id=807}] unless score @s cc_door_cd matches 1.. run function corp_campus:hotel_deny
# room 808
execute if entity @a[x=60,y=111,z=-4,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=808}] if block 61 111 -3 minecraft:iron_door[open=false] run setblock 61 111 -3 minecraft:iron_door[facing=south,half=lower,hinge=left,open=true]
execute if entity @a[x=60,y=111,z=-4,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=808}] if block 61 112 -3 minecraft:iron_door[open=false] run setblock 61 112 -3 minecraft:iron_door[facing=south,half=upper,hinge=left,open=true]
execute unless entity @a[x=60,y=111,z=-4,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=808}] if block 61 111 -3 minecraft:iron_door[open=true] run setblock 61 111 -3 minecraft:iron_door[facing=south,half=lower,hinge=left,open=false]
execute unless entity @a[x=60,y=111,z=-4,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=808}] if block 61 112 -3 minecraft:iron_door[open=true] run setblock 61 112 -3 minecraft:iron_door[facing=south,half=upper,hinge=left,open=false]
execute as @a[x=60,y=111,z=-4,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..}] unless entity @s[scores={cc_room_id=808}] unless score @s cc_door_cd matches 1.. run function corp_campus:hotel_deny
# room 809
execute if entity @a[x=71,y=111,z=-4,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=809}] if block 72 111 -3 minecraft:iron_door[open=false] run setblock 72 111 -3 minecraft:iron_door[facing=south,half=lower,hinge=left,open=true]
execute if entity @a[x=71,y=111,z=-4,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=809}] if block 72 112 -3 minecraft:iron_door[open=false] run setblock 72 112 -3 minecraft:iron_door[facing=south,half=upper,hinge=left,open=true]
execute unless entity @a[x=71,y=111,z=-4,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=809}] if block 72 111 -3 minecraft:iron_door[open=true] run setblock 72 111 -3 minecraft:iron_door[facing=south,half=lower,hinge=left,open=false]
execute unless entity @a[x=71,y=111,z=-4,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=809}] if block 72 112 -3 minecraft:iron_door[open=true] run setblock 72 112 -3 minecraft:iron_door[facing=south,half=upper,hinge=left,open=false]
execute as @a[x=71,y=111,z=-4,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..}] unless entity @s[scores={cc_room_id=809}] unless score @s cc_door_cd matches 1.. run function corp_campus:hotel_deny
# room 810
execute if entity @a[x=49,y=111,z=1,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=810}] if block 50 111 2 minecraft:iron_door[open=false] run setblock 50 111 2 minecraft:iron_door[facing=north,half=lower,hinge=left,open=true]
execute if entity @a[x=49,y=111,z=1,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=810}] if block 50 112 2 minecraft:iron_door[open=false] run setblock 50 112 2 minecraft:iron_door[facing=north,half=upper,hinge=left,open=true]
execute unless entity @a[x=49,y=111,z=1,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=810}] if block 50 111 2 minecraft:iron_door[open=true] run setblock 50 111 2 minecraft:iron_door[facing=north,half=lower,hinge=left,open=false]
execute unless entity @a[x=49,y=111,z=1,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=810}] if block 50 112 2 minecraft:iron_door[open=true] run setblock 50 112 2 minecraft:iron_door[facing=north,half=upper,hinge=left,open=false]
execute as @a[x=49,y=111,z=1,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..}] unless entity @s[scores={cc_room_id=810}] unless score @s cc_door_cd matches 1.. run function corp_campus:hotel_deny
# room 811
execute if entity @a[x=60,y=111,z=1,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=811}] if block 61 111 2 minecraft:iron_door[open=false] run setblock 61 111 2 minecraft:iron_door[facing=north,half=lower,hinge=left,open=true]
execute if entity @a[x=60,y=111,z=1,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=811}] if block 61 112 2 minecraft:iron_door[open=false] run setblock 61 112 2 minecraft:iron_door[facing=north,half=upper,hinge=left,open=true]
execute unless entity @a[x=60,y=111,z=1,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=811}] if block 61 111 2 minecraft:iron_door[open=true] run setblock 61 111 2 minecraft:iron_door[facing=north,half=lower,hinge=left,open=false]
execute unless entity @a[x=60,y=111,z=1,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=811}] if block 61 112 2 minecraft:iron_door[open=true] run setblock 61 112 2 minecraft:iron_door[facing=north,half=upper,hinge=left,open=false]
execute as @a[x=60,y=111,z=1,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..}] unless entity @s[scores={cc_room_id=811}] unless score @s cc_door_cd matches 1.. run function corp_campus:hotel_deny
# room 812
execute if entity @a[x=71,y=111,z=1,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=812}] if block 72 111 2 minecraft:iron_door[open=false] run setblock 72 111 2 minecraft:iron_door[facing=north,half=lower,hinge=left,open=true]
execute if entity @a[x=71,y=111,z=1,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=812}] if block 72 112 2 minecraft:iron_door[open=false] run setblock 72 112 2 minecraft:iron_door[facing=north,half=upper,hinge=left,open=true]
execute unless entity @a[x=71,y=111,z=1,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=812}] if block 72 111 2 minecraft:iron_door[open=true] run setblock 72 111 2 minecraft:iron_door[facing=north,half=lower,hinge=left,open=false]
execute unless entity @a[x=71,y=111,z=1,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=812}] if block 72 112 2 minecraft:iron_door[open=true] run setblock 72 112 2 minecraft:iron_door[facing=north,half=upper,hinge=left,open=false]
execute as @a[x=71,y=111,z=1,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..}] unless entity @s[scores={cc_room_id=812}] unless score @s cc_door_cd matches 1.. run function corp_campus:hotel_deny
# room 901
execute if entity @a[x=45,y=117,z=-26,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=901}] if block 46 117 -25 minecraft:iron_door[open=false] run setblock 46 117 -25 minecraft:iron_door[facing=south,half=lower,hinge=left,open=true]
execute if entity @a[x=45,y=117,z=-26,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=901}] if block 46 118 -25 minecraft:iron_door[open=false] run setblock 46 118 -25 minecraft:iron_door[facing=south,half=upper,hinge=left,open=true]
execute unless entity @a[x=45,y=117,z=-26,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=901}] if block 46 117 -25 minecraft:iron_door[open=true] run setblock 46 117 -25 minecraft:iron_door[facing=south,half=lower,hinge=left,open=false]
execute unless entity @a[x=45,y=117,z=-26,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=901}] if block 46 118 -25 minecraft:iron_door[open=true] run setblock 46 118 -25 minecraft:iron_door[facing=south,half=upper,hinge=left,open=false]
execute as @a[x=45,y=117,z=-26,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..}] unless entity @s[scores={cc_room_id=901}] unless score @s cc_door_cd matches 1.. run function corp_campus:hotel_deny
# room 902
execute if entity @a[x=57,y=117,z=-26,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=902}] if block 58 117 -25 minecraft:iron_door[open=false] run setblock 58 117 -25 minecraft:iron_door[facing=south,half=lower,hinge=left,open=true]
execute if entity @a[x=57,y=117,z=-26,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=902}] if block 58 118 -25 minecraft:iron_door[open=false] run setblock 58 118 -25 minecraft:iron_door[facing=south,half=upper,hinge=left,open=true]
execute unless entity @a[x=57,y=117,z=-26,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=902}] if block 58 117 -25 minecraft:iron_door[open=true] run setblock 58 117 -25 minecraft:iron_door[facing=south,half=lower,hinge=left,open=false]
execute unless entity @a[x=57,y=117,z=-26,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=902}] if block 58 118 -25 minecraft:iron_door[open=true] run setblock 58 118 -25 minecraft:iron_door[facing=south,half=upper,hinge=left,open=false]
execute as @a[x=57,y=117,z=-26,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..}] unless entity @s[scores={cc_room_id=902}] unless score @s cc_door_cd matches 1.. run function corp_campus:hotel_deny
# room 903
execute if entity @a[x=70,y=117,z=-26,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=903}] if block 71 117 -25 minecraft:iron_door[open=false] run setblock 71 117 -25 minecraft:iron_door[facing=south,half=lower,hinge=left,open=true]
execute if entity @a[x=70,y=117,z=-26,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=903}] if block 71 118 -25 minecraft:iron_door[open=false] run setblock 71 118 -25 minecraft:iron_door[facing=south,half=upper,hinge=left,open=true]
execute unless entity @a[x=70,y=117,z=-26,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=903}] if block 71 117 -25 minecraft:iron_door[open=true] run setblock 71 117 -25 minecraft:iron_door[facing=south,half=lower,hinge=left,open=false]
execute unless entity @a[x=70,y=117,z=-26,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=903}] if block 71 118 -25 minecraft:iron_door[open=true] run setblock 71 118 -25 minecraft:iron_door[facing=south,half=upper,hinge=left,open=false]
execute as @a[x=70,y=117,z=-26,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..}] unless entity @s[scores={cc_room_id=903}] unless score @s cc_door_cd matches 1.. run function corp_campus:hotel_deny
# room 904
execute if entity @a[x=46,y=117,z=24,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=904}] if block 47 117 25 minecraft:iron_door[open=false] run setblock 47 117 25 minecraft:iron_door[facing=north,half=lower,hinge=left,open=true]
execute if entity @a[x=46,y=117,z=24,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=904}] if block 47 118 25 minecraft:iron_door[open=false] run setblock 47 118 25 minecraft:iron_door[facing=north,half=upper,hinge=left,open=true]
execute unless entity @a[x=46,y=117,z=24,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=904}] if block 47 117 25 minecraft:iron_door[open=true] run setblock 47 117 25 minecraft:iron_door[facing=north,half=lower,hinge=left,open=false]
execute unless entity @a[x=46,y=117,z=24,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=904}] if block 47 118 25 minecraft:iron_door[open=true] run setblock 47 118 25 minecraft:iron_door[facing=north,half=upper,hinge=left,open=false]
execute as @a[x=46,y=117,z=24,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..}] unless entity @s[scores={cc_room_id=904}] unless score @s cc_door_cd matches 1.. run function corp_campus:hotel_deny
# room 905
execute if entity @a[x=59,y=117,z=24,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=905}] if block 60 117 25 minecraft:iron_door[open=false] run setblock 60 117 25 minecraft:iron_door[facing=north,half=lower,hinge=left,open=true]
execute if entity @a[x=59,y=117,z=24,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=905}] if block 60 118 25 minecraft:iron_door[open=false] run setblock 60 118 25 minecraft:iron_door[facing=north,half=upper,hinge=left,open=true]
execute unless entity @a[x=59,y=117,z=24,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=905}] if block 60 117 25 minecraft:iron_door[open=true] run setblock 60 117 25 minecraft:iron_door[facing=north,half=lower,hinge=left,open=false]
execute unless entity @a[x=59,y=117,z=24,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=905}] if block 60 118 25 minecraft:iron_door[open=true] run setblock 60 118 25 minecraft:iron_door[facing=north,half=upper,hinge=left,open=false]
execute as @a[x=59,y=117,z=24,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..}] unless entity @s[scores={cc_room_id=905}] unless score @s cc_door_cd matches 1.. run function corp_campus:hotel_deny
# room 906
execute if entity @a[x=71,y=117,z=24,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=906}] if block 72 117 25 minecraft:iron_door[open=false] run setblock 72 117 25 minecraft:iron_door[facing=north,half=lower,hinge=left,open=true]
execute if entity @a[x=71,y=117,z=24,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=906}] if block 72 118 25 minecraft:iron_door[open=false] run setblock 72 118 25 minecraft:iron_door[facing=north,half=upper,hinge=left,open=true]
execute unless entity @a[x=71,y=117,z=24,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=906}] if block 72 117 25 minecraft:iron_door[open=true] run setblock 72 117 25 minecraft:iron_door[facing=north,half=lower,hinge=left,open=false]
execute unless entity @a[x=71,y=117,z=24,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=906}] if block 72 118 25 minecraft:iron_door[open=true] run setblock 72 118 25 minecraft:iron_door[facing=north,half=upper,hinge=left,open=false]
execute as @a[x=71,y=117,z=24,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..}] unless entity @s[scores={cc_room_id=906}] unless score @s cc_door_cd matches 1.. run function corp_campus:hotel_deny
# room 907
execute if entity @a[x=49,y=117,z=-4,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=907}] if block 50 117 -3 minecraft:iron_door[open=false] run setblock 50 117 -3 minecraft:iron_door[facing=south,half=lower,hinge=left,open=true]
execute if entity @a[x=49,y=117,z=-4,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=907}] if block 50 118 -3 minecraft:iron_door[open=false] run setblock 50 118 -3 minecraft:iron_door[facing=south,half=upper,hinge=left,open=true]
execute unless entity @a[x=49,y=117,z=-4,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=907}] if block 50 117 -3 minecraft:iron_door[open=true] run setblock 50 117 -3 minecraft:iron_door[facing=south,half=lower,hinge=left,open=false]
execute unless entity @a[x=49,y=117,z=-4,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=907}] if block 50 118 -3 minecraft:iron_door[open=true] run setblock 50 118 -3 minecraft:iron_door[facing=south,half=upper,hinge=left,open=false]
execute as @a[x=49,y=117,z=-4,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..}] unless entity @s[scores={cc_room_id=907}] unless score @s cc_door_cd matches 1.. run function corp_campus:hotel_deny
# room 908
execute if entity @a[x=60,y=117,z=-4,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=908}] if block 61 117 -3 minecraft:iron_door[open=false] run setblock 61 117 -3 minecraft:iron_door[facing=south,half=lower,hinge=left,open=true]
execute if entity @a[x=60,y=117,z=-4,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=908}] if block 61 118 -3 minecraft:iron_door[open=false] run setblock 61 118 -3 minecraft:iron_door[facing=south,half=upper,hinge=left,open=true]
execute unless entity @a[x=60,y=117,z=-4,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=908}] if block 61 117 -3 minecraft:iron_door[open=true] run setblock 61 117 -3 minecraft:iron_door[facing=south,half=lower,hinge=left,open=false]
execute unless entity @a[x=60,y=117,z=-4,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=908}] if block 61 118 -3 minecraft:iron_door[open=true] run setblock 61 118 -3 minecraft:iron_door[facing=south,half=upper,hinge=left,open=false]
execute as @a[x=60,y=117,z=-4,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..}] unless entity @s[scores={cc_room_id=908}] unless score @s cc_door_cd matches 1.. run function corp_campus:hotel_deny
# room 909
execute if entity @a[x=71,y=117,z=-4,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=909}] if block 72 117 -3 minecraft:iron_door[open=false] run setblock 72 117 -3 minecraft:iron_door[facing=south,half=lower,hinge=left,open=true]
execute if entity @a[x=71,y=117,z=-4,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=909}] if block 72 118 -3 minecraft:iron_door[open=false] run setblock 72 118 -3 minecraft:iron_door[facing=south,half=upper,hinge=left,open=true]
execute unless entity @a[x=71,y=117,z=-4,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=909}] if block 72 117 -3 minecraft:iron_door[open=true] run setblock 72 117 -3 minecraft:iron_door[facing=south,half=lower,hinge=left,open=false]
execute unless entity @a[x=71,y=117,z=-4,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=909}] if block 72 118 -3 minecraft:iron_door[open=true] run setblock 72 118 -3 minecraft:iron_door[facing=south,half=upper,hinge=left,open=false]
execute as @a[x=71,y=117,z=-4,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..}] unless entity @s[scores={cc_room_id=909}] unless score @s cc_door_cd matches 1.. run function corp_campus:hotel_deny
# room 910
execute if entity @a[x=49,y=117,z=1,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=910}] if block 50 117 2 minecraft:iron_door[open=false] run setblock 50 117 2 minecraft:iron_door[facing=north,half=lower,hinge=left,open=true]
execute if entity @a[x=49,y=117,z=1,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=910}] if block 50 118 2 minecraft:iron_door[open=false] run setblock 50 118 2 minecraft:iron_door[facing=north,half=upper,hinge=left,open=true]
execute unless entity @a[x=49,y=117,z=1,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=910}] if block 50 117 2 minecraft:iron_door[open=true] run setblock 50 117 2 minecraft:iron_door[facing=north,half=lower,hinge=left,open=false]
execute unless entity @a[x=49,y=117,z=1,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=910}] if block 50 118 2 minecraft:iron_door[open=true] run setblock 50 118 2 minecraft:iron_door[facing=north,half=upper,hinge=left,open=false]
execute as @a[x=49,y=117,z=1,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..}] unless entity @s[scores={cc_room_id=910}] unless score @s cc_door_cd matches 1.. run function corp_campus:hotel_deny
# room 911
execute if entity @a[x=60,y=117,z=1,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=911}] if block 61 117 2 minecraft:iron_door[open=false] run setblock 61 117 2 minecraft:iron_door[facing=north,half=lower,hinge=left,open=true]
execute if entity @a[x=60,y=117,z=1,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=911}] if block 61 118 2 minecraft:iron_door[open=false] run setblock 61 118 2 minecraft:iron_door[facing=north,half=upper,hinge=left,open=true]
execute unless entity @a[x=60,y=117,z=1,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=911}] if block 61 117 2 minecraft:iron_door[open=true] run setblock 61 117 2 minecraft:iron_door[facing=north,half=lower,hinge=left,open=false]
execute unless entity @a[x=60,y=117,z=1,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=911}] if block 61 118 2 minecraft:iron_door[open=true] run setblock 61 118 2 minecraft:iron_door[facing=north,half=upper,hinge=left,open=false]
execute as @a[x=60,y=117,z=1,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..}] unless entity @s[scores={cc_room_id=911}] unless score @s cc_door_cd matches 1.. run function corp_campus:hotel_deny
# room 912
execute if entity @a[x=71,y=117,z=1,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=912}] if block 72 117 2 minecraft:iron_door[open=false] run setblock 72 117 2 minecraft:iron_door[facing=north,half=lower,hinge=left,open=true]
execute if entity @a[x=71,y=117,z=1,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=912}] if block 72 118 2 minecraft:iron_door[open=false] run setblock 72 118 2 minecraft:iron_door[facing=north,half=upper,hinge=left,open=true]
execute unless entity @a[x=71,y=117,z=1,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=912}] if block 72 117 2 minecraft:iron_door[open=true] run setblock 72 117 2 minecraft:iron_door[facing=north,half=lower,hinge=left,open=false]
execute unless entity @a[x=71,y=117,z=1,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=912}] if block 72 118 2 minecraft:iron_door[open=true] run setblock 72 118 2 minecraft:iron_door[facing=north,half=upper,hinge=left,open=false]
execute as @a[x=71,y=117,z=1,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..}] unless entity @s[scores={cc_room_id=912}] unless score @s cc_door_cd matches 1.. run function corp_campus:hotel_deny
# room 1001
execute if entity @a[x=45,y=123,z=-26,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1001}] if block 46 123 -25 minecraft:iron_door[open=false] run setblock 46 123 -25 minecraft:iron_door[facing=south,half=lower,hinge=left,open=true]
execute if entity @a[x=45,y=123,z=-26,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1001}] if block 46 124 -25 minecraft:iron_door[open=false] run setblock 46 124 -25 minecraft:iron_door[facing=south,half=upper,hinge=left,open=true]
execute unless entity @a[x=45,y=123,z=-26,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1001}] if block 46 123 -25 minecraft:iron_door[open=true] run setblock 46 123 -25 minecraft:iron_door[facing=south,half=lower,hinge=left,open=false]
execute unless entity @a[x=45,y=123,z=-26,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1001}] if block 46 124 -25 minecraft:iron_door[open=true] run setblock 46 124 -25 minecraft:iron_door[facing=south,half=upper,hinge=left,open=false]
execute as @a[x=45,y=123,z=-26,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..}] unless entity @s[scores={cc_room_id=1001}] unless score @s cc_door_cd matches 1.. run function corp_campus:hotel_deny
# room 1002
execute if entity @a[x=57,y=123,z=-26,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1002}] if block 58 123 -25 minecraft:iron_door[open=false] run setblock 58 123 -25 minecraft:iron_door[facing=south,half=lower,hinge=left,open=true]
execute if entity @a[x=57,y=123,z=-26,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1002}] if block 58 124 -25 minecraft:iron_door[open=false] run setblock 58 124 -25 minecraft:iron_door[facing=south,half=upper,hinge=left,open=true]
execute unless entity @a[x=57,y=123,z=-26,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1002}] if block 58 123 -25 minecraft:iron_door[open=true] run setblock 58 123 -25 minecraft:iron_door[facing=south,half=lower,hinge=left,open=false]
execute unless entity @a[x=57,y=123,z=-26,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1002}] if block 58 124 -25 minecraft:iron_door[open=true] run setblock 58 124 -25 minecraft:iron_door[facing=south,half=upper,hinge=left,open=false]
execute as @a[x=57,y=123,z=-26,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..}] unless entity @s[scores={cc_room_id=1002}] unless score @s cc_door_cd matches 1.. run function corp_campus:hotel_deny
# room 1003
execute if entity @a[x=70,y=123,z=-26,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1003}] if block 71 123 -25 minecraft:iron_door[open=false] run setblock 71 123 -25 minecraft:iron_door[facing=south,half=lower,hinge=left,open=true]
execute if entity @a[x=70,y=123,z=-26,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1003}] if block 71 124 -25 minecraft:iron_door[open=false] run setblock 71 124 -25 minecraft:iron_door[facing=south,half=upper,hinge=left,open=true]
execute unless entity @a[x=70,y=123,z=-26,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1003}] if block 71 123 -25 minecraft:iron_door[open=true] run setblock 71 123 -25 minecraft:iron_door[facing=south,half=lower,hinge=left,open=false]
execute unless entity @a[x=70,y=123,z=-26,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1003}] if block 71 124 -25 minecraft:iron_door[open=true] run setblock 71 124 -25 minecraft:iron_door[facing=south,half=upper,hinge=left,open=false]
execute as @a[x=70,y=123,z=-26,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..}] unless entity @s[scores={cc_room_id=1003}] unless score @s cc_door_cd matches 1.. run function corp_campus:hotel_deny
# room 1004
execute if entity @a[x=46,y=123,z=24,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1004}] if block 47 123 25 minecraft:iron_door[open=false] run setblock 47 123 25 minecraft:iron_door[facing=north,half=lower,hinge=left,open=true]
execute if entity @a[x=46,y=123,z=24,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1004}] if block 47 124 25 minecraft:iron_door[open=false] run setblock 47 124 25 minecraft:iron_door[facing=north,half=upper,hinge=left,open=true]
execute unless entity @a[x=46,y=123,z=24,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1004}] if block 47 123 25 minecraft:iron_door[open=true] run setblock 47 123 25 minecraft:iron_door[facing=north,half=lower,hinge=left,open=false]
execute unless entity @a[x=46,y=123,z=24,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1004}] if block 47 124 25 minecraft:iron_door[open=true] run setblock 47 124 25 minecraft:iron_door[facing=north,half=upper,hinge=left,open=false]
execute as @a[x=46,y=123,z=24,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..}] unless entity @s[scores={cc_room_id=1004}] unless score @s cc_door_cd matches 1.. run function corp_campus:hotel_deny
# room 1005
execute if entity @a[x=59,y=123,z=24,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1005}] if block 60 123 25 minecraft:iron_door[open=false] run setblock 60 123 25 minecraft:iron_door[facing=north,half=lower,hinge=left,open=true]
execute if entity @a[x=59,y=123,z=24,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1005}] if block 60 124 25 minecraft:iron_door[open=false] run setblock 60 124 25 minecraft:iron_door[facing=north,half=upper,hinge=left,open=true]
execute unless entity @a[x=59,y=123,z=24,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1005}] if block 60 123 25 minecraft:iron_door[open=true] run setblock 60 123 25 minecraft:iron_door[facing=north,half=lower,hinge=left,open=false]
execute unless entity @a[x=59,y=123,z=24,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1005}] if block 60 124 25 minecraft:iron_door[open=true] run setblock 60 124 25 minecraft:iron_door[facing=north,half=upper,hinge=left,open=false]
execute as @a[x=59,y=123,z=24,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..}] unless entity @s[scores={cc_room_id=1005}] unless score @s cc_door_cd matches 1.. run function corp_campus:hotel_deny
# room 1006
execute if entity @a[x=71,y=123,z=24,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1006}] if block 72 123 25 minecraft:iron_door[open=false] run setblock 72 123 25 minecraft:iron_door[facing=north,half=lower,hinge=left,open=true]
execute if entity @a[x=71,y=123,z=24,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1006}] if block 72 124 25 minecraft:iron_door[open=false] run setblock 72 124 25 minecraft:iron_door[facing=north,half=upper,hinge=left,open=true]
execute unless entity @a[x=71,y=123,z=24,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1006}] if block 72 123 25 minecraft:iron_door[open=true] run setblock 72 123 25 minecraft:iron_door[facing=north,half=lower,hinge=left,open=false]
execute unless entity @a[x=71,y=123,z=24,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1006}] if block 72 124 25 minecraft:iron_door[open=true] run setblock 72 124 25 minecraft:iron_door[facing=north,half=upper,hinge=left,open=false]
execute as @a[x=71,y=123,z=24,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..}] unless entity @s[scores={cc_room_id=1006}] unless score @s cc_door_cd matches 1.. run function corp_campus:hotel_deny
# room 1007
execute if entity @a[x=49,y=123,z=-4,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1007}] if block 50 123 -3 minecraft:iron_door[open=false] run setblock 50 123 -3 minecraft:iron_door[facing=south,half=lower,hinge=left,open=true]
execute if entity @a[x=49,y=123,z=-4,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1007}] if block 50 124 -3 minecraft:iron_door[open=false] run setblock 50 124 -3 minecraft:iron_door[facing=south,half=upper,hinge=left,open=true]
execute unless entity @a[x=49,y=123,z=-4,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1007}] if block 50 123 -3 minecraft:iron_door[open=true] run setblock 50 123 -3 minecraft:iron_door[facing=south,half=lower,hinge=left,open=false]
execute unless entity @a[x=49,y=123,z=-4,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1007}] if block 50 124 -3 minecraft:iron_door[open=true] run setblock 50 124 -3 minecraft:iron_door[facing=south,half=upper,hinge=left,open=false]
execute as @a[x=49,y=123,z=-4,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..}] unless entity @s[scores={cc_room_id=1007}] unless score @s cc_door_cd matches 1.. run function corp_campus:hotel_deny
# room 1008
execute if entity @a[x=60,y=123,z=-4,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1008}] if block 61 123 -3 minecraft:iron_door[open=false] run setblock 61 123 -3 minecraft:iron_door[facing=south,half=lower,hinge=left,open=true]
execute if entity @a[x=60,y=123,z=-4,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1008}] if block 61 124 -3 minecraft:iron_door[open=false] run setblock 61 124 -3 minecraft:iron_door[facing=south,half=upper,hinge=left,open=true]
execute unless entity @a[x=60,y=123,z=-4,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1008}] if block 61 123 -3 minecraft:iron_door[open=true] run setblock 61 123 -3 minecraft:iron_door[facing=south,half=lower,hinge=left,open=false]
execute unless entity @a[x=60,y=123,z=-4,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1008}] if block 61 124 -3 minecraft:iron_door[open=true] run setblock 61 124 -3 minecraft:iron_door[facing=south,half=upper,hinge=left,open=false]
execute as @a[x=60,y=123,z=-4,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..}] unless entity @s[scores={cc_room_id=1008}] unless score @s cc_door_cd matches 1.. run function corp_campus:hotel_deny
# room 1009
execute if entity @a[x=71,y=123,z=-4,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1009}] if block 72 123 -3 minecraft:iron_door[open=false] run setblock 72 123 -3 minecraft:iron_door[facing=south,half=lower,hinge=left,open=true]
execute if entity @a[x=71,y=123,z=-4,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1009}] if block 72 124 -3 minecraft:iron_door[open=false] run setblock 72 124 -3 minecraft:iron_door[facing=south,half=upper,hinge=left,open=true]
execute unless entity @a[x=71,y=123,z=-4,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1009}] if block 72 123 -3 minecraft:iron_door[open=true] run setblock 72 123 -3 minecraft:iron_door[facing=south,half=lower,hinge=left,open=false]
execute unless entity @a[x=71,y=123,z=-4,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1009}] if block 72 124 -3 minecraft:iron_door[open=true] run setblock 72 124 -3 minecraft:iron_door[facing=south,half=upper,hinge=left,open=false]
execute as @a[x=71,y=123,z=-4,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..}] unless entity @s[scores={cc_room_id=1009}] unless score @s cc_door_cd matches 1.. run function corp_campus:hotel_deny
# room 1010
execute if entity @a[x=49,y=123,z=1,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1010}] if block 50 123 2 minecraft:iron_door[open=false] run setblock 50 123 2 minecraft:iron_door[facing=north,half=lower,hinge=left,open=true]
execute if entity @a[x=49,y=123,z=1,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1010}] if block 50 124 2 minecraft:iron_door[open=false] run setblock 50 124 2 minecraft:iron_door[facing=north,half=upper,hinge=left,open=true]
execute unless entity @a[x=49,y=123,z=1,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1010}] if block 50 123 2 minecraft:iron_door[open=true] run setblock 50 123 2 minecraft:iron_door[facing=north,half=lower,hinge=left,open=false]
execute unless entity @a[x=49,y=123,z=1,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1010}] if block 50 124 2 minecraft:iron_door[open=true] run setblock 50 124 2 minecraft:iron_door[facing=north,half=upper,hinge=left,open=false]
execute as @a[x=49,y=123,z=1,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..}] unless entity @s[scores={cc_room_id=1010}] unless score @s cc_door_cd matches 1.. run function corp_campus:hotel_deny
# room 1011
execute if entity @a[x=60,y=123,z=1,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1011}] if block 61 123 2 minecraft:iron_door[open=false] run setblock 61 123 2 minecraft:iron_door[facing=north,half=lower,hinge=left,open=true]
execute if entity @a[x=60,y=123,z=1,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1011}] if block 61 124 2 minecraft:iron_door[open=false] run setblock 61 124 2 minecraft:iron_door[facing=north,half=upper,hinge=left,open=true]
execute unless entity @a[x=60,y=123,z=1,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1011}] if block 61 123 2 minecraft:iron_door[open=true] run setblock 61 123 2 minecraft:iron_door[facing=north,half=lower,hinge=left,open=false]
execute unless entity @a[x=60,y=123,z=1,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1011}] if block 61 124 2 minecraft:iron_door[open=true] run setblock 61 124 2 minecraft:iron_door[facing=north,half=upper,hinge=left,open=false]
execute as @a[x=60,y=123,z=1,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..}] unless entity @s[scores={cc_room_id=1011}] unless score @s cc_door_cd matches 1.. run function corp_campus:hotel_deny
# room 1012
execute if entity @a[x=71,y=123,z=1,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1012}] if block 72 123 2 minecraft:iron_door[open=false] run setblock 72 123 2 minecraft:iron_door[facing=north,half=lower,hinge=left,open=true]
execute if entity @a[x=71,y=123,z=1,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1012}] if block 72 124 2 minecraft:iron_door[open=false] run setblock 72 124 2 minecraft:iron_door[facing=north,half=upper,hinge=left,open=true]
execute unless entity @a[x=71,y=123,z=1,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1012}] if block 72 123 2 minecraft:iron_door[open=true] run setblock 72 123 2 minecraft:iron_door[facing=north,half=lower,hinge=left,open=false]
execute unless entity @a[x=71,y=123,z=1,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1012}] if block 72 124 2 minecraft:iron_door[open=true] run setblock 72 124 2 minecraft:iron_door[facing=north,half=upper,hinge=left,open=false]
execute as @a[x=71,y=123,z=1,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..}] unless entity @s[scores={cc_room_id=1012}] unless score @s cc_door_cd matches 1.. run function corp_campus:hotel_deny
# room 1101
execute if entity @a[x=45,y=129,z=-26,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1101}] if block 46 129 -25 minecraft:iron_door[open=false] run setblock 46 129 -25 minecraft:iron_door[facing=south,half=lower,hinge=left,open=true]
execute if entity @a[x=45,y=129,z=-26,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1101}] if block 46 130 -25 minecraft:iron_door[open=false] run setblock 46 130 -25 minecraft:iron_door[facing=south,half=upper,hinge=left,open=true]
execute unless entity @a[x=45,y=129,z=-26,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1101}] if block 46 129 -25 minecraft:iron_door[open=true] run setblock 46 129 -25 minecraft:iron_door[facing=south,half=lower,hinge=left,open=false]
execute unless entity @a[x=45,y=129,z=-26,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1101}] if block 46 130 -25 minecraft:iron_door[open=true] run setblock 46 130 -25 minecraft:iron_door[facing=south,half=upper,hinge=left,open=false]
execute as @a[x=45,y=129,z=-26,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..}] unless entity @s[scores={cc_room_id=1101}] unless score @s cc_door_cd matches 1.. run function corp_campus:hotel_deny
# room 1102
execute if entity @a[x=57,y=129,z=-26,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1102}] if block 58 129 -25 minecraft:iron_door[open=false] run setblock 58 129 -25 minecraft:iron_door[facing=south,half=lower,hinge=left,open=true]
execute if entity @a[x=57,y=129,z=-26,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1102}] if block 58 130 -25 minecraft:iron_door[open=false] run setblock 58 130 -25 minecraft:iron_door[facing=south,half=upper,hinge=left,open=true]
execute unless entity @a[x=57,y=129,z=-26,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1102}] if block 58 129 -25 minecraft:iron_door[open=true] run setblock 58 129 -25 minecraft:iron_door[facing=south,half=lower,hinge=left,open=false]
execute unless entity @a[x=57,y=129,z=-26,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1102}] if block 58 130 -25 minecraft:iron_door[open=true] run setblock 58 130 -25 minecraft:iron_door[facing=south,half=upper,hinge=left,open=false]
execute as @a[x=57,y=129,z=-26,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..}] unless entity @s[scores={cc_room_id=1102}] unless score @s cc_door_cd matches 1.. run function corp_campus:hotel_deny
# room 1103
execute if entity @a[x=70,y=129,z=-26,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1103}] if block 71 129 -25 minecraft:iron_door[open=false] run setblock 71 129 -25 minecraft:iron_door[facing=south,half=lower,hinge=left,open=true]
execute if entity @a[x=70,y=129,z=-26,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1103}] if block 71 130 -25 minecraft:iron_door[open=false] run setblock 71 130 -25 minecraft:iron_door[facing=south,half=upper,hinge=left,open=true]
execute unless entity @a[x=70,y=129,z=-26,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1103}] if block 71 129 -25 minecraft:iron_door[open=true] run setblock 71 129 -25 minecraft:iron_door[facing=south,half=lower,hinge=left,open=false]
execute unless entity @a[x=70,y=129,z=-26,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1103}] if block 71 130 -25 minecraft:iron_door[open=true] run setblock 71 130 -25 minecraft:iron_door[facing=south,half=upper,hinge=left,open=false]
execute as @a[x=70,y=129,z=-26,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..}] unless entity @s[scores={cc_room_id=1103}] unless score @s cc_door_cd matches 1.. run function corp_campus:hotel_deny
# room 1104
execute if entity @a[x=46,y=129,z=24,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1104}] if block 47 129 25 minecraft:iron_door[open=false] run setblock 47 129 25 minecraft:iron_door[facing=north,half=lower,hinge=left,open=true]
execute if entity @a[x=46,y=129,z=24,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1104}] if block 47 130 25 minecraft:iron_door[open=false] run setblock 47 130 25 minecraft:iron_door[facing=north,half=upper,hinge=left,open=true]
execute unless entity @a[x=46,y=129,z=24,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1104}] if block 47 129 25 minecraft:iron_door[open=true] run setblock 47 129 25 minecraft:iron_door[facing=north,half=lower,hinge=left,open=false]
execute unless entity @a[x=46,y=129,z=24,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1104}] if block 47 130 25 minecraft:iron_door[open=true] run setblock 47 130 25 minecraft:iron_door[facing=north,half=upper,hinge=left,open=false]
execute as @a[x=46,y=129,z=24,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..}] unless entity @s[scores={cc_room_id=1104}] unless score @s cc_door_cd matches 1.. run function corp_campus:hotel_deny
# room 1105
execute if entity @a[x=59,y=129,z=24,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1105}] if block 60 129 25 minecraft:iron_door[open=false] run setblock 60 129 25 minecraft:iron_door[facing=north,half=lower,hinge=left,open=true]
execute if entity @a[x=59,y=129,z=24,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1105}] if block 60 130 25 minecraft:iron_door[open=false] run setblock 60 130 25 minecraft:iron_door[facing=north,half=upper,hinge=left,open=true]
execute unless entity @a[x=59,y=129,z=24,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1105}] if block 60 129 25 minecraft:iron_door[open=true] run setblock 60 129 25 minecraft:iron_door[facing=north,half=lower,hinge=left,open=false]
execute unless entity @a[x=59,y=129,z=24,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1105}] if block 60 130 25 minecraft:iron_door[open=true] run setblock 60 130 25 minecraft:iron_door[facing=north,half=upper,hinge=left,open=false]
execute as @a[x=59,y=129,z=24,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..}] unless entity @s[scores={cc_room_id=1105}] unless score @s cc_door_cd matches 1.. run function corp_campus:hotel_deny
# room 1106
execute if entity @a[x=71,y=129,z=24,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1106}] if block 72 129 25 minecraft:iron_door[open=false] run setblock 72 129 25 minecraft:iron_door[facing=north,half=lower,hinge=left,open=true]
execute if entity @a[x=71,y=129,z=24,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1106}] if block 72 130 25 minecraft:iron_door[open=false] run setblock 72 130 25 minecraft:iron_door[facing=north,half=upper,hinge=left,open=true]
execute unless entity @a[x=71,y=129,z=24,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1106}] if block 72 129 25 minecraft:iron_door[open=true] run setblock 72 129 25 minecraft:iron_door[facing=north,half=lower,hinge=left,open=false]
execute unless entity @a[x=71,y=129,z=24,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1106}] if block 72 130 25 minecraft:iron_door[open=true] run setblock 72 130 25 minecraft:iron_door[facing=north,half=upper,hinge=left,open=false]
execute as @a[x=71,y=129,z=24,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..}] unless entity @s[scores={cc_room_id=1106}] unless score @s cc_door_cd matches 1.. run function corp_campus:hotel_deny
# room 1107
execute if entity @a[x=49,y=129,z=-4,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1107}] if block 50 129 -3 minecraft:iron_door[open=false] run setblock 50 129 -3 minecraft:iron_door[facing=south,half=lower,hinge=left,open=true]
execute if entity @a[x=49,y=129,z=-4,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1107}] if block 50 130 -3 minecraft:iron_door[open=false] run setblock 50 130 -3 minecraft:iron_door[facing=south,half=upper,hinge=left,open=true]
execute unless entity @a[x=49,y=129,z=-4,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1107}] if block 50 129 -3 minecraft:iron_door[open=true] run setblock 50 129 -3 minecraft:iron_door[facing=south,half=lower,hinge=left,open=false]
execute unless entity @a[x=49,y=129,z=-4,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1107}] if block 50 130 -3 minecraft:iron_door[open=true] run setblock 50 130 -3 minecraft:iron_door[facing=south,half=upper,hinge=left,open=false]
execute as @a[x=49,y=129,z=-4,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..}] unless entity @s[scores={cc_room_id=1107}] unless score @s cc_door_cd matches 1.. run function corp_campus:hotel_deny
# room 1108
execute if entity @a[x=60,y=129,z=-4,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1108}] if block 61 129 -3 minecraft:iron_door[open=false] run setblock 61 129 -3 minecraft:iron_door[facing=south,half=lower,hinge=left,open=true]
execute if entity @a[x=60,y=129,z=-4,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1108}] if block 61 130 -3 minecraft:iron_door[open=false] run setblock 61 130 -3 minecraft:iron_door[facing=south,half=upper,hinge=left,open=true]
execute unless entity @a[x=60,y=129,z=-4,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1108}] if block 61 129 -3 minecraft:iron_door[open=true] run setblock 61 129 -3 minecraft:iron_door[facing=south,half=lower,hinge=left,open=false]
execute unless entity @a[x=60,y=129,z=-4,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1108}] if block 61 130 -3 minecraft:iron_door[open=true] run setblock 61 130 -3 minecraft:iron_door[facing=south,half=upper,hinge=left,open=false]
execute as @a[x=60,y=129,z=-4,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..}] unless entity @s[scores={cc_room_id=1108}] unless score @s cc_door_cd matches 1.. run function corp_campus:hotel_deny
# room 1109
execute if entity @a[x=71,y=129,z=-4,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1109}] if block 72 129 -3 minecraft:iron_door[open=false] run setblock 72 129 -3 minecraft:iron_door[facing=south,half=lower,hinge=left,open=true]
execute if entity @a[x=71,y=129,z=-4,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1109}] if block 72 130 -3 minecraft:iron_door[open=false] run setblock 72 130 -3 minecraft:iron_door[facing=south,half=upper,hinge=left,open=true]
execute unless entity @a[x=71,y=129,z=-4,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1109}] if block 72 129 -3 minecraft:iron_door[open=true] run setblock 72 129 -3 minecraft:iron_door[facing=south,half=lower,hinge=left,open=false]
execute unless entity @a[x=71,y=129,z=-4,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1109}] if block 72 130 -3 minecraft:iron_door[open=true] run setblock 72 130 -3 minecraft:iron_door[facing=south,half=upper,hinge=left,open=false]
execute as @a[x=71,y=129,z=-4,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..}] unless entity @s[scores={cc_room_id=1109}] unless score @s cc_door_cd matches 1.. run function corp_campus:hotel_deny
# room 1110
execute if entity @a[x=49,y=129,z=1,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1110}] if block 50 129 2 minecraft:iron_door[open=false] run setblock 50 129 2 minecraft:iron_door[facing=north,half=lower,hinge=left,open=true]
execute if entity @a[x=49,y=129,z=1,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1110}] if block 50 130 2 minecraft:iron_door[open=false] run setblock 50 130 2 minecraft:iron_door[facing=north,half=upper,hinge=left,open=true]
execute unless entity @a[x=49,y=129,z=1,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1110}] if block 50 129 2 minecraft:iron_door[open=true] run setblock 50 129 2 minecraft:iron_door[facing=north,half=lower,hinge=left,open=false]
execute unless entity @a[x=49,y=129,z=1,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1110}] if block 50 130 2 minecraft:iron_door[open=true] run setblock 50 130 2 minecraft:iron_door[facing=north,half=upper,hinge=left,open=false]
execute as @a[x=49,y=129,z=1,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..}] unless entity @s[scores={cc_room_id=1110}] unless score @s cc_door_cd matches 1.. run function corp_campus:hotel_deny
# room 1111
execute if entity @a[x=60,y=129,z=1,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1111}] if block 61 129 2 minecraft:iron_door[open=false] run setblock 61 129 2 minecraft:iron_door[facing=north,half=lower,hinge=left,open=true]
execute if entity @a[x=60,y=129,z=1,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1111}] if block 61 130 2 minecraft:iron_door[open=false] run setblock 61 130 2 minecraft:iron_door[facing=north,half=upper,hinge=left,open=true]
execute unless entity @a[x=60,y=129,z=1,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1111}] if block 61 129 2 minecraft:iron_door[open=true] run setblock 61 129 2 minecraft:iron_door[facing=north,half=lower,hinge=left,open=false]
execute unless entity @a[x=60,y=129,z=1,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1111}] if block 61 130 2 minecraft:iron_door[open=true] run setblock 61 130 2 minecraft:iron_door[facing=north,half=upper,hinge=left,open=false]
execute as @a[x=60,y=129,z=1,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..}] unless entity @s[scores={cc_room_id=1111}] unless score @s cc_door_cd matches 1.. run function corp_campus:hotel_deny
# room 1112
execute if entity @a[x=71,y=129,z=1,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1112}] if block 72 129 2 minecraft:iron_door[open=false] run setblock 72 129 2 minecraft:iron_door[facing=north,half=lower,hinge=left,open=true]
execute if entity @a[x=71,y=129,z=1,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1112}] if block 72 130 2 minecraft:iron_door[open=false] run setblock 72 130 2 minecraft:iron_door[facing=north,half=upper,hinge=left,open=true]
execute unless entity @a[x=71,y=129,z=1,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1112}] if block 72 129 2 minecraft:iron_door[open=true] run setblock 72 129 2 minecraft:iron_door[facing=north,half=lower,hinge=left,open=false]
execute unless entity @a[x=71,y=129,z=1,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1112}] if block 72 130 2 minecraft:iron_door[open=true] run setblock 72 130 2 minecraft:iron_door[facing=north,half=upper,hinge=left,open=false]
execute as @a[x=71,y=129,z=1,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..}] unless entity @s[scores={cc_room_id=1112}] unless score @s cc_door_cd matches 1.. run function corp_campus:hotel_deny
# room 1201
execute if entity @a[x=45,y=135,z=-26,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1201}] if block 46 135 -25 minecraft:iron_door[open=false] run setblock 46 135 -25 minecraft:iron_door[facing=south,half=lower,hinge=left,open=true]
execute if entity @a[x=45,y=135,z=-26,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1201}] if block 46 136 -25 minecraft:iron_door[open=false] run setblock 46 136 -25 minecraft:iron_door[facing=south,half=upper,hinge=left,open=true]
execute unless entity @a[x=45,y=135,z=-26,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1201}] if block 46 135 -25 minecraft:iron_door[open=true] run setblock 46 135 -25 minecraft:iron_door[facing=south,half=lower,hinge=left,open=false]
execute unless entity @a[x=45,y=135,z=-26,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1201}] if block 46 136 -25 minecraft:iron_door[open=true] run setblock 46 136 -25 minecraft:iron_door[facing=south,half=upper,hinge=left,open=false]
execute as @a[x=45,y=135,z=-26,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..}] unless entity @s[scores={cc_room_id=1201}] unless score @s cc_door_cd matches 1.. run function corp_campus:hotel_deny
# room 1202
execute if entity @a[x=57,y=135,z=-26,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1202}] if block 58 135 -25 minecraft:iron_door[open=false] run setblock 58 135 -25 minecraft:iron_door[facing=south,half=lower,hinge=left,open=true]
execute if entity @a[x=57,y=135,z=-26,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1202}] if block 58 136 -25 minecraft:iron_door[open=false] run setblock 58 136 -25 minecraft:iron_door[facing=south,half=upper,hinge=left,open=true]
execute unless entity @a[x=57,y=135,z=-26,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1202}] if block 58 135 -25 minecraft:iron_door[open=true] run setblock 58 135 -25 minecraft:iron_door[facing=south,half=lower,hinge=left,open=false]
execute unless entity @a[x=57,y=135,z=-26,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1202}] if block 58 136 -25 minecraft:iron_door[open=true] run setblock 58 136 -25 minecraft:iron_door[facing=south,half=upper,hinge=left,open=false]
execute as @a[x=57,y=135,z=-26,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..}] unless entity @s[scores={cc_room_id=1202}] unless score @s cc_door_cd matches 1.. run function corp_campus:hotel_deny
# room 1203
execute if entity @a[x=70,y=135,z=-26,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1203}] if block 71 135 -25 minecraft:iron_door[open=false] run setblock 71 135 -25 minecraft:iron_door[facing=south,half=lower,hinge=left,open=true]
execute if entity @a[x=70,y=135,z=-26,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1203}] if block 71 136 -25 minecraft:iron_door[open=false] run setblock 71 136 -25 minecraft:iron_door[facing=south,half=upper,hinge=left,open=true]
execute unless entity @a[x=70,y=135,z=-26,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1203}] if block 71 135 -25 minecraft:iron_door[open=true] run setblock 71 135 -25 minecraft:iron_door[facing=south,half=lower,hinge=left,open=false]
execute unless entity @a[x=70,y=135,z=-26,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1203}] if block 71 136 -25 minecraft:iron_door[open=true] run setblock 71 136 -25 minecraft:iron_door[facing=south,half=upper,hinge=left,open=false]
execute as @a[x=70,y=135,z=-26,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..}] unless entity @s[scores={cc_room_id=1203}] unless score @s cc_door_cd matches 1.. run function corp_campus:hotel_deny
# room 1204
execute if entity @a[x=46,y=135,z=24,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1204}] if block 47 135 25 minecraft:iron_door[open=false] run setblock 47 135 25 minecraft:iron_door[facing=north,half=lower,hinge=left,open=true]
execute if entity @a[x=46,y=135,z=24,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1204}] if block 47 136 25 minecraft:iron_door[open=false] run setblock 47 136 25 minecraft:iron_door[facing=north,half=upper,hinge=left,open=true]
execute unless entity @a[x=46,y=135,z=24,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1204}] if block 47 135 25 minecraft:iron_door[open=true] run setblock 47 135 25 minecraft:iron_door[facing=north,half=lower,hinge=left,open=false]
execute unless entity @a[x=46,y=135,z=24,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1204}] if block 47 136 25 minecraft:iron_door[open=true] run setblock 47 136 25 minecraft:iron_door[facing=north,half=upper,hinge=left,open=false]
execute as @a[x=46,y=135,z=24,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..}] unless entity @s[scores={cc_room_id=1204}] unless score @s cc_door_cd matches 1.. run function corp_campus:hotel_deny
# room 1205
execute if entity @a[x=59,y=135,z=24,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1205}] if block 60 135 25 minecraft:iron_door[open=false] run setblock 60 135 25 minecraft:iron_door[facing=north,half=lower,hinge=left,open=true]
execute if entity @a[x=59,y=135,z=24,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1205}] if block 60 136 25 minecraft:iron_door[open=false] run setblock 60 136 25 minecraft:iron_door[facing=north,half=upper,hinge=left,open=true]
execute unless entity @a[x=59,y=135,z=24,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1205}] if block 60 135 25 minecraft:iron_door[open=true] run setblock 60 135 25 minecraft:iron_door[facing=north,half=lower,hinge=left,open=false]
execute unless entity @a[x=59,y=135,z=24,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1205}] if block 60 136 25 minecraft:iron_door[open=true] run setblock 60 136 25 minecraft:iron_door[facing=north,half=upper,hinge=left,open=false]
execute as @a[x=59,y=135,z=24,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..}] unless entity @s[scores={cc_room_id=1205}] unless score @s cc_door_cd matches 1.. run function corp_campus:hotel_deny
# room 1206
execute if entity @a[x=71,y=135,z=24,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1206}] if block 72 135 25 minecraft:iron_door[open=false] run setblock 72 135 25 minecraft:iron_door[facing=north,half=lower,hinge=left,open=true]
execute if entity @a[x=71,y=135,z=24,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1206}] if block 72 136 25 minecraft:iron_door[open=false] run setblock 72 136 25 minecraft:iron_door[facing=north,half=upper,hinge=left,open=true]
execute unless entity @a[x=71,y=135,z=24,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1206}] if block 72 135 25 minecraft:iron_door[open=true] run setblock 72 135 25 minecraft:iron_door[facing=north,half=lower,hinge=left,open=false]
execute unless entity @a[x=71,y=135,z=24,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1206}] if block 72 136 25 minecraft:iron_door[open=true] run setblock 72 136 25 minecraft:iron_door[facing=north,half=upper,hinge=left,open=false]
execute as @a[x=71,y=135,z=24,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..}] unless entity @s[scores={cc_room_id=1206}] unless score @s cc_door_cd matches 1.. run function corp_campus:hotel_deny
# room 1207
execute if entity @a[x=49,y=135,z=-4,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1207}] if block 50 135 -3 minecraft:iron_door[open=false] run setblock 50 135 -3 minecraft:iron_door[facing=south,half=lower,hinge=left,open=true]
execute if entity @a[x=49,y=135,z=-4,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1207}] if block 50 136 -3 minecraft:iron_door[open=false] run setblock 50 136 -3 minecraft:iron_door[facing=south,half=upper,hinge=left,open=true]
execute unless entity @a[x=49,y=135,z=-4,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1207}] if block 50 135 -3 minecraft:iron_door[open=true] run setblock 50 135 -3 minecraft:iron_door[facing=south,half=lower,hinge=left,open=false]
execute unless entity @a[x=49,y=135,z=-4,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1207}] if block 50 136 -3 minecraft:iron_door[open=true] run setblock 50 136 -3 minecraft:iron_door[facing=south,half=upper,hinge=left,open=false]
execute as @a[x=49,y=135,z=-4,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..}] unless entity @s[scores={cc_room_id=1207}] unless score @s cc_door_cd matches 1.. run function corp_campus:hotel_deny
# room 1208
execute if entity @a[x=60,y=135,z=-4,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1208}] if block 61 135 -3 minecraft:iron_door[open=false] run setblock 61 135 -3 minecraft:iron_door[facing=south,half=lower,hinge=left,open=true]
execute if entity @a[x=60,y=135,z=-4,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1208}] if block 61 136 -3 minecraft:iron_door[open=false] run setblock 61 136 -3 minecraft:iron_door[facing=south,half=upper,hinge=left,open=true]
execute unless entity @a[x=60,y=135,z=-4,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1208}] if block 61 135 -3 minecraft:iron_door[open=true] run setblock 61 135 -3 minecraft:iron_door[facing=south,half=lower,hinge=left,open=false]
execute unless entity @a[x=60,y=135,z=-4,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1208}] if block 61 136 -3 minecraft:iron_door[open=true] run setblock 61 136 -3 minecraft:iron_door[facing=south,half=upper,hinge=left,open=false]
execute as @a[x=60,y=135,z=-4,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..}] unless entity @s[scores={cc_room_id=1208}] unless score @s cc_door_cd matches 1.. run function corp_campus:hotel_deny
# room 1209
execute if entity @a[x=71,y=135,z=-4,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1209}] if block 72 135 -3 minecraft:iron_door[open=false] run setblock 72 135 -3 minecraft:iron_door[facing=south,half=lower,hinge=left,open=true]
execute if entity @a[x=71,y=135,z=-4,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1209}] if block 72 136 -3 minecraft:iron_door[open=false] run setblock 72 136 -3 minecraft:iron_door[facing=south,half=upper,hinge=left,open=true]
execute unless entity @a[x=71,y=135,z=-4,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1209}] if block 72 135 -3 minecraft:iron_door[open=true] run setblock 72 135 -3 minecraft:iron_door[facing=south,half=lower,hinge=left,open=false]
execute unless entity @a[x=71,y=135,z=-4,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1209}] if block 72 136 -3 minecraft:iron_door[open=true] run setblock 72 136 -3 minecraft:iron_door[facing=south,half=upper,hinge=left,open=false]
execute as @a[x=71,y=135,z=-4,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..}] unless entity @s[scores={cc_room_id=1209}] unless score @s cc_door_cd matches 1.. run function corp_campus:hotel_deny
# room 1210
execute if entity @a[x=49,y=135,z=1,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1210}] if block 50 135 2 minecraft:iron_door[open=false] run setblock 50 135 2 minecraft:iron_door[facing=north,half=lower,hinge=left,open=true]
execute if entity @a[x=49,y=135,z=1,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1210}] if block 50 136 2 minecraft:iron_door[open=false] run setblock 50 136 2 minecraft:iron_door[facing=north,half=upper,hinge=left,open=true]
execute unless entity @a[x=49,y=135,z=1,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1210}] if block 50 135 2 minecraft:iron_door[open=true] run setblock 50 135 2 minecraft:iron_door[facing=north,half=lower,hinge=left,open=false]
execute unless entity @a[x=49,y=135,z=1,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1210}] if block 50 136 2 minecraft:iron_door[open=true] run setblock 50 136 2 minecraft:iron_door[facing=north,half=upper,hinge=left,open=false]
execute as @a[x=49,y=135,z=1,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..}] unless entity @s[scores={cc_room_id=1210}] unless score @s cc_door_cd matches 1.. run function corp_campus:hotel_deny
# room 1211
execute if entity @a[x=60,y=135,z=1,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1211}] if block 61 135 2 minecraft:iron_door[open=false] run setblock 61 135 2 minecraft:iron_door[facing=north,half=lower,hinge=left,open=true]
execute if entity @a[x=60,y=135,z=1,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1211}] if block 61 136 2 minecraft:iron_door[open=false] run setblock 61 136 2 minecraft:iron_door[facing=north,half=upper,hinge=left,open=true]
execute unless entity @a[x=60,y=135,z=1,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1211}] if block 61 135 2 minecraft:iron_door[open=true] run setblock 61 135 2 minecraft:iron_door[facing=north,half=lower,hinge=left,open=false]
execute unless entity @a[x=60,y=135,z=1,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1211}] if block 61 136 2 minecraft:iron_door[open=true] run setblock 61 136 2 minecraft:iron_door[facing=north,half=upper,hinge=left,open=false]
execute as @a[x=60,y=135,z=1,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..}] unless entity @s[scores={cc_room_id=1211}] unless score @s cc_door_cd matches 1.. run function corp_campus:hotel_deny
# room 1212
execute if entity @a[x=71,y=135,z=1,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1212}] if block 72 135 2 minecraft:iron_door[open=false] run setblock 72 135 2 minecraft:iron_door[facing=north,half=lower,hinge=left,open=true]
execute if entity @a[x=71,y=135,z=1,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1212}] if block 72 136 2 minecraft:iron_door[open=false] run setblock 72 136 2 minecraft:iron_door[facing=north,half=upper,hinge=left,open=true]
execute unless entity @a[x=71,y=135,z=1,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1212}] if block 72 135 2 minecraft:iron_door[open=true] run setblock 72 135 2 minecraft:iron_door[facing=north,half=lower,hinge=left,open=false]
execute unless entity @a[x=71,y=135,z=1,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1212}] if block 72 136 2 minecraft:iron_door[open=true] run setblock 72 136 2 minecraft:iron_door[facing=north,half=upper,hinge=left,open=false]
execute as @a[x=71,y=135,z=1,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..}] unless entity @s[scores={cc_room_id=1212}] unless score @s cc_door_cd matches 1.. run function corp_campus:hotel_deny
# room 1301
execute if entity @a[x=45,y=141,z=-26,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1301}] if block 46 141 -25 minecraft:iron_door[open=false] run setblock 46 141 -25 minecraft:iron_door[facing=south,half=lower,hinge=left,open=true]
execute if entity @a[x=45,y=141,z=-26,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1301}] if block 46 142 -25 minecraft:iron_door[open=false] run setblock 46 142 -25 minecraft:iron_door[facing=south,half=upper,hinge=left,open=true]
execute unless entity @a[x=45,y=141,z=-26,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1301}] if block 46 141 -25 minecraft:iron_door[open=true] run setblock 46 141 -25 minecraft:iron_door[facing=south,half=lower,hinge=left,open=false]
execute unless entity @a[x=45,y=141,z=-26,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1301}] if block 46 142 -25 minecraft:iron_door[open=true] run setblock 46 142 -25 minecraft:iron_door[facing=south,half=upper,hinge=left,open=false]
execute as @a[x=45,y=141,z=-26,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..}] unless entity @s[scores={cc_room_id=1301}] unless score @s cc_door_cd matches 1.. run function corp_campus:hotel_deny
# room 1302
execute if entity @a[x=57,y=141,z=-26,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1302}] if block 58 141 -25 minecraft:iron_door[open=false] run setblock 58 141 -25 minecraft:iron_door[facing=south,half=lower,hinge=left,open=true]
execute if entity @a[x=57,y=141,z=-26,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1302}] if block 58 142 -25 minecraft:iron_door[open=false] run setblock 58 142 -25 minecraft:iron_door[facing=south,half=upper,hinge=left,open=true]
execute unless entity @a[x=57,y=141,z=-26,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1302}] if block 58 141 -25 minecraft:iron_door[open=true] run setblock 58 141 -25 minecraft:iron_door[facing=south,half=lower,hinge=left,open=false]
execute unless entity @a[x=57,y=141,z=-26,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1302}] if block 58 142 -25 minecraft:iron_door[open=true] run setblock 58 142 -25 minecraft:iron_door[facing=south,half=upper,hinge=left,open=false]
execute as @a[x=57,y=141,z=-26,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..}] unless entity @s[scores={cc_room_id=1302}] unless score @s cc_door_cd matches 1.. run function corp_campus:hotel_deny
# room 1303
execute if entity @a[x=70,y=141,z=-26,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1303}] if block 71 141 -25 minecraft:iron_door[open=false] run setblock 71 141 -25 minecraft:iron_door[facing=south,half=lower,hinge=left,open=true]
execute if entity @a[x=70,y=141,z=-26,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1303}] if block 71 142 -25 minecraft:iron_door[open=false] run setblock 71 142 -25 minecraft:iron_door[facing=south,half=upper,hinge=left,open=true]
execute unless entity @a[x=70,y=141,z=-26,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1303}] if block 71 141 -25 minecraft:iron_door[open=true] run setblock 71 141 -25 minecraft:iron_door[facing=south,half=lower,hinge=left,open=false]
execute unless entity @a[x=70,y=141,z=-26,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1303}] if block 71 142 -25 minecraft:iron_door[open=true] run setblock 71 142 -25 minecraft:iron_door[facing=south,half=upper,hinge=left,open=false]
execute as @a[x=70,y=141,z=-26,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..}] unless entity @s[scores={cc_room_id=1303}] unless score @s cc_door_cd matches 1.. run function corp_campus:hotel_deny
# room 1304
execute if entity @a[x=46,y=141,z=24,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1304}] if block 47 141 25 minecraft:iron_door[open=false] run setblock 47 141 25 minecraft:iron_door[facing=north,half=lower,hinge=left,open=true]
execute if entity @a[x=46,y=141,z=24,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1304}] if block 47 142 25 minecraft:iron_door[open=false] run setblock 47 142 25 minecraft:iron_door[facing=north,half=upper,hinge=left,open=true]
execute unless entity @a[x=46,y=141,z=24,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1304}] if block 47 141 25 minecraft:iron_door[open=true] run setblock 47 141 25 minecraft:iron_door[facing=north,half=lower,hinge=left,open=false]
execute unless entity @a[x=46,y=141,z=24,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1304}] if block 47 142 25 minecraft:iron_door[open=true] run setblock 47 142 25 minecraft:iron_door[facing=north,half=upper,hinge=left,open=false]
execute as @a[x=46,y=141,z=24,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..}] unless entity @s[scores={cc_room_id=1304}] unless score @s cc_door_cd matches 1.. run function corp_campus:hotel_deny
# room 1305
execute if entity @a[x=59,y=141,z=24,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1305}] if block 60 141 25 minecraft:iron_door[open=false] run setblock 60 141 25 minecraft:iron_door[facing=north,half=lower,hinge=left,open=true]
execute if entity @a[x=59,y=141,z=24,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1305}] if block 60 142 25 minecraft:iron_door[open=false] run setblock 60 142 25 minecraft:iron_door[facing=north,half=upper,hinge=left,open=true]
execute unless entity @a[x=59,y=141,z=24,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1305}] if block 60 141 25 minecraft:iron_door[open=true] run setblock 60 141 25 minecraft:iron_door[facing=north,half=lower,hinge=left,open=false]
execute unless entity @a[x=59,y=141,z=24,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1305}] if block 60 142 25 minecraft:iron_door[open=true] run setblock 60 142 25 minecraft:iron_door[facing=north,half=upper,hinge=left,open=false]
execute as @a[x=59,y=141,z=24,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..}] unless entity @s[scores={cc_room_id=1305}] unless score @s cc_door_cd matches 1.. run function corp_campus:hotel_deny
# room 1306
execute if entity @a[x=71,y=141,z=24,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1306}] if block 72 141 25 minecraft:iron_door[open=false] run setblock 72 141 25 minecraft:iron_door[facing=north,half=lower,hinge=left,open=true]
execute if entity @a[x=71,y=141,z=24,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1306}] if block 72 142 25 minecraft:iron_door[open=false] run setblock 72 142 25 minecraft:iron_door[facing=north,half=upper,hinge=left,open=true]
execute unless entity @a[x=71,y=141,z=24,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1306}] if block 72 141 25 minecraft:iron_door[open=true] run setblock 72 141 25 minecraft:iron_door[facing=north,half=lower,hinge=left,open=false]
execute unless entity @a[x=71,y=141,z=24,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1306}] if block 72 142 25 minecraft:iron_door[open=true] run setblock 72 142 25 minecraft:iron_door[facing=north,half=upper,hinge=left,open=false]
execute as @a[x=71,y=141,z=24,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..}] unless entity @s[scores={cc_room_id=1306}] unless score @s cc_door_cd matches 1.. run function corp_campus:hotel_deny
# room 1307
execute if entity @a[x=49,y=141,z=-4,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1307}] if block 50 141 -3 minecraft:iron_door[open=false] run setblock 50 141 -3 minecraft:iron_door[facing=south,half=lower,hinge=left,open=true]
execute if entity @a[x=49,y=141,z=-4,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1307}] if block 50 142 -3 minecraft:iron_door[open=false] run setblock 50 142 -3 minecraft:iron_door[facing=south,half=upper,hinge=left,open=true]
execute unless entity @a[x=49,y=141,z=-4,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1307}] if block 50 141 -3 minecraft:iron_door[open=true] run setblock 50 141 -3 minecraft:iron_door[facing=south,half=lower,hinge=left,open=false]
execute unless entity @a[x=49,y=141,z=-4,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1307}] if block 50 142 -3 minecraft:iron_door[open=true] run setblock 50 142 -3 minecraft:iron_door[facing=south,half=upper,hinge=left,open=false]
execute as @a[x=49,y=141,z=-4,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..}] unless entity @s[scores={cc_room_id=1307}] unless score @s cc_door_cd matches 1.. run function corp_campus:hotel_deny
# room 1308
execute if entity @a[x=60,y=141,z=-4,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1308}] if block 61 141 -3 minecraft:iron_door[open=false] run setblock 61 141 -3 minecraft:iron_door[facing=south,half=lower,hinge=left,open=true]
execute if entity @a[x=60,y=141,z=-4,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1308}] if block 61 142 -3 minecraft:iron_door[open=false] run setblock 61 142 -3 minecraft:iron_door[facing=south,half=upper,hinge=left,open=true]
execute unless entity @a[x=60,y=141,z=-4,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1308}] if block 61 141 -3 minecraft:iron_door[open=true] run setblock 61 141 -3 minecraft:iron_door[facing=south,half=lower,hinge=left,open=false]
execute unless entity @a[x=60,y=141,z=-4,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1308}] if block 61 142 -3 minecraft:iron_door[open=true] run setblock 61 142 -3 minecraft:iron_door[facing=south,half=upper,hinge=left,open=false]
execute as @a[x=60,y=141,z=-4,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..}] unless entity @s[scores={cc_room_id=1308}] unless score @s cc_door_cd matches 1.. run function corp_campus:hotel_deny
# room 1309
execute if entity @a[x=71,y=141,z=-4,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1309}] if block 72 141 -3 minecraft:iron_door[open=false] run setblock 72 141 -3 minecraft:iron_door[facing=south,half=lower,hinge=left,open=true]
execute if entity @a[x=71,y=141,z=-4,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1309}] if block 72 142 -3 minecraft:iron_door[open=false] run setblock 72 142 -3 minecraft:iron_door[facing=south,half=upper,hinge=left,open=true]
execute unless entity @a[x=71,y=141,z=-4,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1309}] if block 72 141 -3 minecraft:iron_door[open=true] run setblock 72 141 -3 minecraft:iron_door[facing=south,half=lower,hinge=left,open=false]
execute unless entity @a[x=71,y=141,z=-4,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1309}] if block 72 142 -3 minecraft:iron_door[open=true] run setblock 72 142 -3 minecraft:iron_door[facing=south,half=upper,hinge=left,open=false]
execute as @a[x=71,y=141,z=-4,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..}] unless entity @s[scores={cc_room_id=1309}] unless score @s cc_door_cd matches 1.. run function corp_campus:hotel_deny
# room 1310
execute if entity @a[x=49,y=141,z=1,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1310}] if block 50 141 2 minecraft:iron_door[open=false] run setblock 50 141 2 minecraft:iron_door[facing=north,half=lower,hinge=left,open=true]
execute if entity @a[x=49,y=141,z=1,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1310}] if block 50 142 2 minecraft:iron_door[open=false] run setblock 50 142 2 minecraft:iron_door[facing=north,half=upper,hinge=left,open=true]
execute unless entity @a[x=49,y=141,z=1,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1310}] if block 50 141 2 minecraft:iron_door[open=true] run setblock 50 141 2 minecraft:iron_door[facing=north,half=lower,hinge=left,open=false]
execute unless entity @a[x=49,y=141,z=1,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1310}] if block 50 142 2 minecraft:iron_door[open=true] run setblock 50 142 2 minecraft:iron_door[facing=north,half=upper,hinge=left,open=false]
execute as @a[x=49,y=141,z=1,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..}] unless entity @s[scores={cc_room_id=1310}] unless score @s cc_door_cd matches 1.. run function corp_campus:hotel_deny
# room 1311
execute if entity @a[x=60,y=141,z=1,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1311}] if block 61 141 2 minecraft:iron_door[open=false] run setblock 61 141 2 minecraft:iron_door[facing=north,half=lower,hinge=left,open=true]
execute if entity @a[x=60,y=141,z=1,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1311}] if block 61 142 2 minecraft:iron_door[open=false] run setblock 61 142 2 minecraft:iron_door[facing=north,half=upper,hinge=left,open=true]
execute unless entity @a[x=60,y=141,z=1,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1311}] if block 61 141 2 minecraft:iron_door[open=true] run setblock 61 141 2 minecraft:iron_door[facing=north,half=lower,hinge=left,open=false]
execute unless entity @a[x=60,y=141,z=1,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1311}] if block 61 142 2 minecraft:iron_door[open=true] run setblock 61 142 2 minecraft:iron_door[facing=north,half=upper,hinge=left,open=false]
execute as @a[x=60,y=141,z=1,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..}] unless entity @s[scores={cc_room_id=1311}] unless score @s cc_door_cd matches 1.. run function corp_campus:hotel_deny
# room 1312
execute if entity @a[x=71,y=141,z=1,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1312}] if block 72 141 2 minecraft:iron_door[open=false] run setblock 72 141 2 minecraft:iron_door[facing=north,half=lower,hinge=left,open=true]
execute if entity @a[x=71,y=141,z=1,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1312}] if block 72 142 2 minecraft:iron_door[open=false] run setblock 72 142 2 minecraft:iron_door[facing=north,half=upper,hinge=left,open=true]
execute unless entity @a[x=71,y=141,z=1,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1312}] if block 72 141 2 minecraft:iron_door[open=true] run setblock 72 141 2 minecraft:iron_door[facing=north,half=lower,hinge=left,open=false]
execute unless entity @a[x=71,y=141,z=1,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..,cc_room_id=1312}] if block 72 142 2 minecraft:iron_door[open=true] run setblock 72 142 2 minecraft:iron_door[facing=north,half=upper,hinge=left,open=false]
execute as @a[x=71,y=141,z=1,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=3..}] unless entity @s[scores={cc_room_id=1312}] unless score @s cc_door_cd matches 1.. run function corp_campus:hotel_deny
