# Step 2-3: 自動ドア＆権限扉の簡易判定（cc_role + ICカード所持）
# tick.mcfunction から毎tick実行する
# 方角: 北=-Z / 南=+Z / 西=-X / 東=+X

# --- 0. 警告クールダウンの減算 ---
scoreboard players remove @a[scores={cc_door_cd=1..}] cc_door_cd 1

# --- 1. 「ICカードをメインハンドに持っている」タグの更新 ---
execute as @a[tag=cc_has_card] unless items entity @s weapon.mainhand minecraft:paper[minecraft:custom_data~{cc_card:true}] run tag @s remove cc_has_card
execute as @a[tag=!cc_has_card] if items entity @s weapon.mainhand minecraft:paper[minecraft:custom_data~{cc_card:true}] run tag @s add cc_has_card

# ========== B1F 表玄関 自動ドア (40,65..67,11..13) 誰でも開く ==========
execute unless score #global cc_lockdown matches 1 if entity @a[x=36,y=65,z=9,dx=7,dy=2,dz=6] if block 40 65 11 minecraft:light_blue_stained_glass run fill 40 65 11 40 67 13 minecraft:air
execute unless score #global cc_lockdown matches 1 unless entity @a[x=36,y=65,z=9,dx=7,dy=2,dz=6] if block 40 65 11 minecraft:air run fill 40 65 11 40 67 13 minecraft:light_blue_stained_glass

# ========== B1F コンビニ入口 自動ドア (45..47,65..67,8) 誰でも開く ==========
execute unless score #global cc_lockdown matches 1 if entity @a[x=43,y=65,z=5,dx=6,dy=2,dz=5] if block 45 65 8 minecraft:light_blue_stained_glass run fill 45 65 8 47 67 8 minecraft:air
execute unless score #global cc_lockdown matches 1 unless entity @a[x=43,y=65,z=5,dx=6,dy=2,dz=5] if block 45 65 8 minecraft:air run fill 45 65 8 47 67 8 minecraft:light_blue_stained_glass

# ========== B1F 中央ICゲート (44,65..66,10..14) 必要: Guest以上 + カード ==========
execute if entity @a[x=42,y=65,z=9,dx=4,dy=1,dz=7,tag=cc_has_card,scores={cc_role=0..}] if block 44 65 10 minecraft:polished_blackstone_wall run playsound minecraft:block.iron_door.open master @a 44 65 10 0.8 1.2
execute unless score #global cc_lockdown matches 1 if entity @a[x=42,y=65,z=9,dx=4,dy=1,dz=7,tag=cc_has_card,scores={cc_role=0..}] if block 44 65 10 minecraft:polished_blackstone_wall run fill 44 65 10 44 66 14 minecraft:air
execute unless entity @a[x=42,y=65,z=9,dx=4,dy=1,dz=7,tag=cc_has_card,scores={cc_role=0..}] if block 44 65 10 minecraft:air run playsound minecraft:block.iron_door.close master @a 44 65 10 0.8 1.2
execute unless score #global cc_lockdown matches 1 unless entity @a[x=42,y=65,z=9,dx=4,dy=1,dz=7,tag=cc_has_card,scores={cc_role=0..}] if block 44 65 10 minecraft:air run fill 44 65 10 44 66 14 minecraft:polished_blackstone_wall
execute as @a[x=42,y=65,z=9,dx=4,dy=1,dz=7,tag=!cc_has_card] unless score @s cc_door_cd matches 1.. run function corp_campus:door_deny

# ========== B1F 食堂入口ゲート (49,65..66,11..13) 必要: Employee以上 + カード ==========
execute if entity @a[x=47,y=65,z=10,dx=4,dy=1,dz=4,tag=cc_has_card,scores={cc_role=1..}] if block 49 65 11 minecraft:polished_blackstone_wall run playsound minecraft:block.iron_door.open master @a 49 65 11 0.8 1.2
execute unless score #global cc_lockdown matches 1 if entity @a[x=47,y=65,z=10,dx=4,dy=1,dz=4,tag=cc_has_card,scores={cc_role=1..}] if block 49 65 11 minecraft:polished_blackstone_wall run fill 49 65 11 49 66 13 minecraft:air
execute unless entity @a[x=47,y=65,z=10,dx=4,dy=1,dz=4,tag=cc_has_card,scores={cc_role=1..}] if block 49 65 11 minecraft:air run playsound minecraft:block.iron_door.close master @a 49 65 11 0.8 1.2
execute unless score #global cc_lockdown matches 1 unless entity @a[x=47,y=65,z=10,dx=4,dy=1,dz=4,tag=cc_has_card,scores={cc_role=1..}] if block 49 65 11 minecraft:air run fill 49 65 11 49 66 13 minecraft:polished_blackstone_wall
execute as @a[x=47,y=65,z=10,dx=4,dy=1,dz=4,tag=!cc_has_card] unless score @s cc_door_cd matches 1.. run function corp_campus:door_deny
execute as @a[x=47,y=65,z=10,dx=4,dy=1,dz=4,tag=cc_has_card,scores={cc_role=..0}] unless score @s cc_door_cd matches 1.. run function corp_campus:door_deny

# ========== B1F 厨房裏口1 (52,65..66,5) 必要: Service以上 + カード ==========
execute unless score #global cc_lockdown matches 1 if entity @a[x=50,y=65,z=3,dx=4,dy=1,dz=4,tag=cc_has_card,scores={cc_role=2..}] if block 52 65 5 minecraft:iron_door[open=false] run playsound minecraft:block.iron_door.open master @a 52 65 5 0.8 1.0
execute unless score #global cc_lockdown matches 1 if entity @a[x=50,y=65,z=3,dx=4,dy=1,dz=4,tag=cc_has_card,scores={cc_role=2..}] if block 52 65 5 minecraft:iron_door[open=false] run setblock 52 65 5 minecraft:iron_door[facing=west,half=lower,hinge=left,open=true]
execute unless score #global cc_lockdown matches 1 if entity @a[x=50,y=65,z=3,dx=4,dy=1,dz=4,tag=cc_has_card,scores={cc_role=2..}] if block 52 66 5 minecraft:iron_door[open=false] run setblock 52 66 5 minecraft:iron_door[facing=west,half=upper,hinge=left,open=true]
execute unless entity @a[x=50,y=65,z=3,dx=4,dy=1,dz=4,tag=cc_has_card,scores={cc_role=2..}] if block 52 65 5 minecraft:iron_door[open=true] run playsound minecraft:block.iron_door.close master @a 52 65 5 0.8 1.0
execute unless entity @a[x=50,y=65,z=3,dx=4,dy=1,dz=4,tag=cc_has_card,scores={cc_role=2..}] if block 52 65 5 minecraft:iron_door[open=true] run setblock 52 65 5 minecraft:iron_door[facing=west,half=lower,hinge=left,open=false]
execute unless entity @a[x=50,y=65,z=3,dx=4,dy=1,dz=4,tag=cc_has_card,scores={cc_role=2..}] if block 52 66 5 minecraft:iron_door[open=true] run setblock 52 66 5 minecraft:iron_door[facing=west,half=upper,hinge=left,open=false]
execute as @a[x=50,y=65,z=3,dx=4,dy=1,dz=4,tag=!cc_has_card] unless score @s cc_door_cd matches 1.. run function corp_campus:door_deny
execute as @a[x=50,y=65,z=3,dx=4,dy=1,dz=4,tag=cc_has_card,scores={cc_role=..1}] unless score @s cc_door_cd matches 1.. run function corp_campus:door_deny

# ========== B1F 厨房裏口2 (53,65..66,8) 必要: Service以上 + カード ==========
execute unless score #global cc_lockdown matches 1 if entity @a[x=51,y=65,z=6,dx=4,dy=1,dz=4,tag=cc_has_card,scores={cc_role=2..}] if block 53 65 8 minecraft:iron_door[open=false] run playsound minecraft:block.iron_door.open master @a 53 65 8 0.8 1.0
execute unless score #global cc_lockdown matches 1 if entity @a[x=51,y=65,z=6,dx=4,dy=1,dz=4,tag=cc_has_card,scores={cc_role=2..}] if block 53 65 8 minecraft:iron_door[open=false] run setblock 53 65 8 minecraft:iron_door[facing=south,half=lower,hinge=left,open=true]
execute unless score #global cc_lockdown matches 1 if entity @a[x=51,y=65,z=6,dx=4,dy=1,dz=4,tag=cc_has_card,scores={cc_role=2..}] if block 53 66 8 minecraft:iron_door[open=false] run setblock 53 66 8 minecraft:iron_door[facing=south,half=upper,hinge=left,open=true]
execute unless entity @a[x=51,y=65,z=6,dx=4,dy=1,dz=4,tag=cc_has_card,scores={cc_role=2..}] if block 53 65 8 minecraft:iron_door[open=true] run playsound minecraft:block.iron_door.close master @a 53 65 8 0.8 1.0
execute unless entity @a[x=51,y=65,z=6,dx=4,dy=1,dz=4,tag=cc_has_card,scores={cc_role=2..}] if block 53 65 8 minecraft:iron_door[open=true] run setblock 53 65 8 minecraft:iron_door[facing=south,half=lower,hinge=left,open=false]
execute unless entity @a[x=51,y=65,z=6,dx=4,dy=1,dz=4,tag=cc_has_card,scores={cc_role=2..}] if block 53 66 8 minecraft:iron_door[open=true] run setblock 53 66 8 minecraft:iron_door[facing=south,half=upper,hinge=left,open=false]
execute as @a[x=51,y=65,z=6,dx=4,dy=1,dz=4,tag=!cc_has_card] unless score @s cc_door_cd matches 1.. run function corp_campus:door_deny
execute as @a[x=51,y=65,z=6,dx=4,dy=1,dz=4,tag=cc_has_card,scores={cc_role=..1}] unless score @s cc_door_cd matches 1.. run function corp_campus:door_deny

# ========== B2F テスト客室ドア (45,72..73,14) 必要: Hotel Guest以上 + カード ==========
execute unless score #global cc_lockdown matches 1 if entity @a[x=43,y=72,z=12,dx=4,dy=1,dz=4,tag=cc_has_card,scores={cc_role=3..}] if block 45 72 14 minecraft:iron_door[open=false] run playsound minecraft:block.iron_door.open master @a 45 72 14 0.8 1.0
execute unless score #global cc_lockdown matches 1 if entity @a[x=43,y=72,z=12,dx=4,dy=1,dz=4,tag=cc_has_card,scores={cc_role=3..}] if block 45 72 14 minecraft:iron_door[open=false] run setblock 45 72 14 minecraft:iron_door[facing=south,half=lower,hinge=left,open=true]
execute unless score #global cc_lockdown matches 1 if entity @a[x=43,y=72,z=12,dx=4,dy=1,dz=4,tag=cc_has_card,scores={cc_role=3..}] if block 45 73 14 minecraft:iron_door[open=false] run setblock 45 73 14 minecraft:iron_door[facing=south,half=upper,hinge=left,open=true]
execute unless entity @a[x=43,y=72,z=12,dx=4,dy=1,dz=4,tag=cc_has_card,scores={cc_role=3..}] if block 45 72 14 minecraft:iron_door[open=true] run playsound minecraft:block.iron_door.close master @a 45 72 14 0.8 1.0
execute unless entity @a[x=43,y=72,z=12,dx=4,dy=1,dz=4,tag=cc_has_card,scores={cc_role=3..}] if block 45 72 14 minecraft:iron_door[open=true] run setblock 45 72 14 minecraft:iron_door[facing=south,half=lower,hinge=left,open=false]
execute unless entity @a[x=43,y=72,z=12,dx=4,dy=1,dz=4,tag=cc_has_card,scores={cc_role=3..}] if block 45 73 14 minecraft:iron_door[open=true] run setblock 45 73 14 minecraft:iron_door[facing=south,half=upper,hinge=left,open=false]
execute as @a[x=43,y=72,z=12,dx=4,dy=1,dz=4,tag=!cc_has_card] unless score @s cc_door_cd matches 1.. run function corp_campus:door_deny
execute as @a[x=43,y=72,z=12,dx=4,dy=1,dz=4,tag=cc_has_card,scores={cc_role=..2}] unless score @s cc_door_cd matches 1.. run function corp_campus:door_deny

# ========== D棟 D2-IN-01 裏廊下接続扉 (24,49..50,45..47) 必要: Security以上 + カード ==========
execute unless score #global cc_lockdown matches 1 if entity @a[x=22,y=49,z=43,dx=4,dy=1,dz=6,tag=cc_has_card,scores={cc_role=4..}] if block 24 49 45 minecraft:iron_door[open=false] run playsound minecraft:block.iron_door.open master @a 24 49 45 0.8 1.0
execute unless score #global cc_lockdown matches 1 if entity @a[x=22,y=49,z=43,dx=4,dy=1,dz=6,tag=cc_has_card,scores={cc_role=4..}] if block 24 49 45 minecraft:iron_door[open=false] run setblock 24 49 45 minecraft:iron_door[facing=west,half=lower,hinge=left,open=true]
execute unless score #global cc_lockdown matches 1 if entity @a[x=22,y=49,z=43,dx=4,dy=1,dz=6,tag=cc_has_card,scores={cc_role=4..}] if block 24 50 45 minecraft:iron_door[open=false] run setblock 24 50 45 minecraft:iron_door[facing=west,half=upper,hinge=left,open=true]
execute unless score #global cc_lockdown matches 1 if entity @a[x=22,y=49,z=43,dx=4,dy=1,dz=6,tag=cc_has_card,scores={cc_role=4..}] if block 24 49 46 minecraft:iron_door[open=false] run playsound minecraft:block.iron_door.open master @a 24 49 46 0.8 1.0
execute unless score #global cc_lockdown matches 1 if entity @a[x=22,y=49,z=43,dx=4,dy=1,dz=6,tag=cc_has_card,scores={cc_role=4..}] if block 24 49 46 minecraft:iron_door[open=false] run setblock 24 49 46 minecraft:iron_door[facing=west,half=lower,hinge=left,open=true]
execute unless score #global cc_lockdown matches 1 if entity @a[x=22,y=49,z=43,dx=4,dy=1,dz=6,tag=cc_has_card,scores={cc_role=4..}] if block 24 50 46 minecraft:iron_door[open=false] run setblock 24 50 46 minecraft:iron_door[facing=west,half=upper,hinge=left,open=true]
execute unless score #global cc_lockdown matches 1 if entity @a[x=22,y=49,z=43,dx=4,dy=1,dz=6,tag=cc_has_card,scores={cc_role=4..}] if block 24 49 47 minecraft:iron_door[open=false] run playsound minecraft:block.iron_door.open master @a 24 49 47 0.8 1.0
execute unless score #global cc_lockdown matches 1 if entity @a[x=22,y=49,z=43,dx=4,dy=1,dz=6,tag=cc_has_card,scores={cc_role=4..}] if block 24 49 47 minecraft:iron_door[open=false] run setblock 24 49 47 minecraft:iron_door[facing=west,half=lower,hinge=left,open=true]
execute unless score #global cc_lockdown matches 1 if entity @a[x=22,y=49,z=43,dx=4,dy=1,dz=6,tag=cc_has_card,scores={cc_role=4..}] if block 24 50 47 minecraft:iron_door[open=false] run setblock 24 50 47 minecraft:iron_door[facing=west,half=upper,hinge=left,open=true]
execute unless entity @a[x=22,y=49,z=43,dx=4,dy=1,dz=6,tag=cc_has_card,scores={cc_role=4..}] if block 24 49 45 minecraft:iron_door[open=true] run playsound minecraft:block.iron_door.close master @a 24 49 45 0.8 1.0
execute unless entity @a[x=22,y=49,z=43,dx=4,dy=1,dz=6,tag=cc_has_card,scores={cc_role=4..}] if block 24 49 45 minecraft:iron_door[open=true] run setblock 24 49 45 minecraft:iron_door[facing=west,half=lower,hinge=left,open=false]
execute unless entity @a[x=22,y=49,z=43,dx=4,dy=1,dz=6,tag=cc_has_card,scores={cc_role=4..}] if block 24 50 45 minecraft:iron_door[open=true] run setblock 24 50 45 minecraft:iron_door[facing=west,half=upper,hinge=left,open=false]
execute unless entity @a[x=22,y=49,z=43,dx=4,dy=1,dz=6,tag=cc_has_card,scores={cc_role=4..}] if block 24 49 46 minecraft:iron_door[open=true] run playsound minecraft:block.iron_door.close master @a 24 49 46 0.8 1.0
execute unless entity @a[x=22,y=49,z=43,dx=4,dy=1,dz=6,tag=cc_has_card,scores={cc_role=4..}] if block 24 49 46 minecraft:iron_door[open=true] run setblock 24 49 46 minecraft:iron_door[facing=west,half=lower,hinge=left,open=false]
execute unless entity @a[x=22,y=49,z=43,dx=4,dy=1,dz=6,tag=cc_has_card,scores={cc_role=4..}] if block 24 50 46 minecraft:iron_door[open=true] run setblock 24 50 46 minecraft:iron_door[facing=west,half=upper,hinge=left,open=false]
execute unless entity @a[x=22,y=49,z=43,dx=4,dy=1,dz=6,tag=cc_has_card,scores={cc_role=4..}] if block 24 49 47 minecraft:iron_door[open=true] run playsound minecraft:block.iron_door.close master @a 24 49 47 0.8 1.0
execute unless entity @a[x=22,y=49,z=43,dx=4,dy=1,dz=6,tag=cc_has_card,scores={cc_role=4..}] if block 24 49 47 minecraft:iron_door[open=true] run setblock 24 49 47 minecraft:iron_door[facing=west,half=lower,hinge=left,open=false]
execute unless entity @a[x=22,y=49,z=43,dx=4,dy=1,dz=6,tag=cc_has_card,scores={cc_role=4..}] if block 24 50 47 minecraft:iron_door[open=true] run setblock 24 50 47 minecraft:iron_door[facing=west,half=upper,hinge=left,open=false]
execute as @a[x=22,y=49,z=43,dx=4,dy=1,dz=6,tag=!cc_has_card] unless score @s cc_door_cd matches 1.. run function corp_campus:door_deny
execute as @a[x=22,y=49,z=43,dx=4,dy=1,dz=6,tag=cc_has_card,scores={cc_role=..3}] unless score @s cc_door_cd matches 1.. run function corp_campus:door_deny

# ========== Phase 4 追加分（ホテル・D棟新設扉・時間帯・業務） ==========
function corp_campus:phase4_tick
