# Step 4-3: D棟 新設保安扉の開閉 (cc_role >= 4 + カード)
# 呼び出し: phase4_tick.mcfunction (D棟にプレイヤーがいる時のみ)
# B2F 集団房
execute unless score #global cc_lockdown matches 1 if entity @a[x=-20,y=49,z=44,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=4..}] if block -19 49 45 minecraft:iron_door[open=false] run playsound minecraft:block.iron_door.open master @a -19 49 45 0.8 1.0
execute unless score #global cc_lockdown matches 1 if entity @a[x=-20,y=49,z=44,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=4..}] if block -19 49 45 minecraft:iron_door[open=false] run setblock -19 49 45 minecraft:iron_door[facing=north,half=lower,hinge=left,open=true]
execute unless score #global cc_lockdown matches 1 if entity @a[x=-20,y=49,z=44,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=4..}] if block -19 50 45 minecraft:iron_door[open=false] run setblock -19 50 45 minecraft:iron_door[facing=north,half=upper,hinge=left,open=true]
execute unless entity @a[x=-20,y=49,z=44,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=4..}] if block -19 49 45 minecraft:iron_door[open=true] run playsound minecraft:block.iron_door.close master @a -19 49 45 0.8 1.0
execute unless entity @a[x=-20,y=49,z=44,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=4..}] if block -19 49 45 minecraft:iron_door[open=true] run setblock -19 49 45 minecraft:iron_door[facing=north,half=lower,hinge=left,open=false]
execute unless entity @a[x=-20,y=49,z=44,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=4..}] if block -19 50 45 minecraft:iron_door[open=true] run setblock -19 50 45 minecraft:iron_door[facing=north,half=upper,hinge=left,open=false]
execute as @a[x=-20,y=49,z=44,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=..3}] unless score @s cc_door_cd matches 1.. run function corp_campus:door_deny
# B2F 独房B
execute unless score #global cc_lockdown matches 1 if entity @a[x=-12,y=49,z=44,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=4..}] if block -11 49 45 minecraft:iron_door[open=false] run playsound minecraft:block.iron_door.open master @a -11 49 45 0.8 1.0
execute unless score #global cc_lockdown matches 1 if entity @a[x=-12,y=49,z=44,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=4..}] if block -11 49 45 minecraft:iron_door[open=false] run setblock -11 49 45 minecraft:iron_door[facing=north,half=lower,hinge=left,open=true]
execute unless score #global cc_lockdown matches 1 if entity @a[x=-12,y=49,z=44,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=4..}] if block -11 50 45 minecraft:iron_door[open=false] run setblock -11 50 45 minecraft:iron_door[facing=north,half=upper,hinge=left,open=true]
execute unless entity @a[x=-12,y=49,z=44,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=4..}] if block -11 49 45 minecraft:iron_door[open=true] run playsound minecraft:block.iron_door.close master @a -11 49 45 0.8 1.0
execute unless entity @a[x=-12,y=49,z=44,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=4..}] if block -11 49 45 minecraft:iron_door[open=true] run setblock -11 49 45 minecraft:iron_door[facing=north,half=lower,hinge=left,open=false]
execute unless entity @a[x=-12,y=49,z=44,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=4..}] if block -11 50 45 minecraft:iron_door[open=true] run setblock -11 50 45 minecraft:iron_door[facing=north,half=upper,hinge=left,open=false]
execute as @a[x=-12,y=49,z=44,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=..3}] unless score @s cc_door_cd matches 1.. run function corp_campus:door_deny
# B2F 独房C
execute unless score #global cc_lockdown matches 1 if entity @a[x=-6,y=49,z=44,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=4..}] if block -5 49 45 minecraft:iron_door[open=false] run playsound minecraft:block.iron_door.open master @a -5 49 45 0.8 1.0
execute unless score #global cc_lockdown matches 1 if entity @a[x=-6,y=49,z=44,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=4..}] if block -5 49 45 minecraft:iron_door[open=false] run setblock -5 49 45 minecraft:iron_door[facing=north,half=lower,hinge=left,open=true]
execute unless score #global cc_lockdown matches 1 if entity @a[x=-6,y=49,z=44,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=4..}] if block -5 50 45 minecraft:iron_door[open=false] run setblock -5 50 45 minecraft:iron_door[facing=north,half=upper,hinge=left,open=true]
execute unless entity @a[x=-6,y=49,z=44,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=4..}] if block -5 49 45 minecraft:iron_door[open=true] run playsound minecraft:block.iron_door.close master @a -5 49 45 0.8 1.0
execute unless entity @a[x=-6,y=49,z=44,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=4..}] if block -5 49 45 minecraft:iron_door[open=true] run setblock -5 49 45 minecraft:iron_door[facing=north,half=lower,hinge=left,open=false]
execute unless entity @a[x=-6,y=49,z=44,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=4..}] if block -5 50 45 minecraft:iron_door[open=true] run setblock -5 50 45 minecraft:iron_door[facing=north,half=upper,hinge=left,open=false]
execute as @a[x=-6,y=49,z=44,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=..3}] unless score @s cc_door_cd matches 1.. run function corp_campus:door_deny
# B2F 独房D
execute unless score #global cc_lockdown matches 1 if entity @a[x=0,y=49,z=44,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=4..}] if block 1 49 45 minecraft:iron_door[open=false] run playsound minecraft:block.iron_door.open master @a 1 49 45 0.8 1.0
execute unless score #global cc_lockdown matches 1 if entity @a[x=0,y=49,z=44,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=4..}] if block 1 49 45 minecraft:iron_door[open=false] run setblock 1 49 45 minecraft:iron_door[facing=north,half=lower,hinge=left,open=true]
execute unless score #global cc_lockdown matches 1 if entity @a[x=0,y=49,z=44,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=4..}] if block 1 50 45 minecraft:iron_door[open=false] run setblock 1 50 45 minecraft:iron_door[facing=north,half=upper,hinge=left,open=true]
execute unless entity @a[x=0,y=49,z=44,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=4..}] if block 1 49 45 minecraft:iron_door[open=true] run playsound minecraft:block.iron_door.close master @a 1 49 45 0.8 1.0
execute unless entity @a[x=0,y=49,z=44,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=4..}] if block 1 49 45 minecraft:iron_door[open=true] run setblock 1 49 45 minecraft:iron_door[facing=north,half=lower,hinge=left,open=false]
execute unless entity @a[x=0,y=49,z=44,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=4..}] if block 1 50 45 minecraft:iron_door[open=true] run setblock 1 50 45 minecraft:iron_door[facing=north,half=upper,hinge=left,open=false]
execute as @a[x=0,y=49,z=44,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=..3}] unless score @s cc_door_cd matches 1.. run function corp_campus:door_deny
# B2F 証拠保管庫
execute unless score #global cc_lockdown matches 1 if entity @a[x=-14,y=49,z=60,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=4..}] if block -13 49 61 minecraft:iron_door[open=false] run playsound minecraft:block.iron_door.open master @a -13 49 61 0.8 1.0
execute unless score #global cc_lockdown matches 1 if entity @a[x=-14,y=49,z=60,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=4..}] if block -13 49 61 minecraft:iron_door[open=false] run setblock -13 49 61 minecraft:iron_door[facing=north,half=lower,hinge=left,open=true]
execute unless score #global cc_lockdown matches 1 if entity @a[x=-14,y=49,z=60,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=4..}] if block -13 50 61 minecraft:iron_door[open=false] run setblock -13 50 61 minecraft:iron_door[facing=north,half=upper,hinge=left,open=true]
execute unless entity @a[x=-14,y=49,z=60,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=4..}] if block -13 49 61 minecraft:iron_door[open=true] run playsound minecraft:block.iron_door.close master @a -13 49 61 0.8 1.0
execute unless entity @a[x=-14,y=49,z=60,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=4..}] if block -13 49 61 minecraft:iron_door[open=true] run setblock -13 49 61 minecraft:iron_door[facing=north,half=lower,hinge=left,open=false]
execute unless entity @a[x=-14,y=49,z=60,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=4..}] if block -13 50 61 minecraft:iron_door[open=true] run setblock -13 50 61 minecraft:iron_door[facing=north,half=upper,hinge=left,open=false]
execute as @a[x=-14,y=49,z=60,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=..3}] unless score @s cc_door_cd matches 1.. run function corp_campus:door_deny
# B2F 独房E
execute unless score #global cc_lockdown matches 1 if entity @a[x=-5,y=49,z=60,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=4..}] if block -4 49 61 minecraft:iron_door[open=false] run playsound minecraft:block.iron_door.open master @a -4 49 61 0.8 1.0
execute unless score #global cc_lockdown matches 1 if entity @a[x=-5,y=49,z=60,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=4..}] if block -4 49 61 minecraft:iron_door[open=false] run setblock -4 49 61 minecraft:iron_door[facing=north,half=lower,hinge=left,open=true]
execute unless score #global cc_lockdown matches 1 if entity @a[x=-5,y=49,z=60,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=4..}] if block -4 50 61 minecraft:iron_door[open=false] run setblock -4 50 61 minecraft:iron_door[facing=north,half=upper,hinge=left,open=true]
execute unless entity @a[x=-5,y=49,z=60,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=4..}] if block -4 49 61 minecraft:iron_door[open=true] run playsound minecraft:block.iron_door.close master @a -4 49 61 0.8 1.0
execute unless entity @a[x=-5,y=49,z=60,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=4..}] if block -4 49 61 minecraft:iron_door[open=true] run setblock -4 49 61 minecraft:iron_door[facing=north,half=lower,hinge=left,open=false]
execute unless entity @a[x=-5,y=49,z=60,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=4..}] if block -4 50 61 minecraft:iron_door[open=true] run setblock -4 50 61 minecraft:iron_door[facing=north,half=upper,hinge=left,open=false]
execute as @a[x=-5,y=49,z=60,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=..3}] unless score @s cc_door_cd matches 1.. run function corp_campus:door_deny
# B2F 予備房
execute unless score #global cc_lockdown matches 1 if entity @a[x=10,y=49,z=60,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=4..}] if block 11 49 61 minecraft:iron_door[open=false] run playsound minecraft:block.iron_door.open master @a 11 49 61 0.8 1.0
execute unless score #global cc_lockdown matches 1 if entity @a[x=10,y=49,z=60,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=4..}] if block 11 49 61 minecraft:iron_door[open=false] run setblock 11 49 61 minecraft:iron_door[facing=north,half=lower,hinge=left,open=true]
execute unless score #global cc_lockdown matches 1 if entity @a[x=10,y=49,z=60,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=4..}] if block 11 50 61 minecraft:iron_door[open=false] run setblock 11 50 61 minecraft:iron_door[facing=north,half=upper,hinge=left,open=true]
execute unless entity @a[x=10,y=49,z=60,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=4..}] if block 11 49 61 minecraft:iron_door[open=true] run playsound minecraft:block.iron_door.close master @a 11 49 61 0.8 1.0
execute unless entity @a[x=10,y=49,z=60,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=4..}] if block 11 49 61 minecraft:iron_door[open=true] run setblock 11 49 61 minecraft:iron_door[facing=north,half=lower,hinge=left,open=false]
execute unless entity @a[x=10,y=49,z=60,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=4..}] if block 11 50 61 minecraft:iron_door[open=true] run setblock 11 50 61 minecraft:iron_door[facing=north,half=upper,hinge=left,open=false]
execute as @a[x=10,y=49,z=60,dx=2,dy=1,dz=2,tag=cc_has_card,scores={cc_role=..3}] unless score @s cc_door_cd matches 1.. run function corp_campus:door_deny
