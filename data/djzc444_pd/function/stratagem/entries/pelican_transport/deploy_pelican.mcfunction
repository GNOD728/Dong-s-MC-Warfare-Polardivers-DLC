# 部署可驾驶鹈鹕-1 空中运输机（400 HP · 甲10 · 韧3 · 1机长+4乘员 · 机鼻自动机炮75发 · 干扰弹3组）
scoreboard players add #next_mid djzc444_pd.mech_id 1

kill @e[tag=pd_pelican_fly_new]
summon minecraft:horse ~ ~ ~ {Tags:["pd_pelican_fly","pd_pelican_fly_new","pd_pelican_fly_dropping"],Tame:1b,NoAI:1b,NoGravity:1b,Silent:1b,PersistenceRequired:1b,DeathLootTable:"minecraft:empty",active_effects:[{id:"minecraft:invisibility",duration:-1,amplifier:0b,show_particles:0b,show_icon:0b}],equipment:{saddle:{id:"minecraft:saddle",count:1,components:{"minecraft:equippable":{slot:"saddle"},"minecraft:enchantments":{"minecraft:binding_curse":1},"minecraft:custom_data":{tags:["pd_pelican_saddle"]}}}},attributes:[{id:"minecraft:max_health",base:400.0d},{id:"minecraft:scale",base:1.55d},{id:"minecraft:movement_speed",base:0.0d},{id:"minecraft:jump_strength",base:0.0d},{id:"minecraft:knockback_resistance",base:1.0d},{id:"minecraft:armor",base:10.0d},{id:"minecraft:armor_toughness",base:3.0d}],Health:400.0f}

scoreboard players operation @e[type=horse,tag=pd_pelican_fly_new,limit=1] djzc444_pd.mech_id = #next_mid djzc444_pd.mech_id
scoreboard players operation @e[type=horse,tag=pd_pelican_fly_new,limit=1] djzc444_pd.owner = @s djzc444_pd.owner
scoreboard players operation @e[type=horse,tag=pd_pelican_fly_new,limit=1] djzc444_pd.team = @s djzc444_pd.team
# fuse=44 -> 从 y+22 匀速下降 0.5/tick 至地面
scoreboard players set @e[type=horse,tag=pd_pelican_fly_new,limit=1] djzc444_pd.fuse 44
# m_ar = 机鼻自动机炮备弹 75 发；m_al = 当前连发计数 (0..2)；m_cdr = 机炮射速/停顿 CD
scoreboard players set @e[type=horse,tag=pd_pelican_fly_new,limit=1] djzc444_pd.m_ar 75
scoreboard players set @e[type=horse,tag=pd_pelican_fly_new,limit=1] djzc444_pd.m_al 0
scoreboard players set @e[type=horse,tag=pd_pelican_fly_new,limit=1] djzc444_pd.m_cdr 0
# m_flags = 干扰弹剩余组数 (3)；m_cdl = 干扰弹冷却 (tick)
scoreboard players set @e[type=horse,tag=pd_pelican_fly_new,limit=1] djzc444_pd.m_flags 3
scoreboard players set @e[type=horse,tag=pd_pelican_fly_new,limit=1] djzc444_pd.m_cdl 0

# 前/中两具中继受击箱（400 HP · 甲10 · 韧3，纯 Health 转发，零受击停滞）
kill @e[tag=pd_pelican_hb_new]
summon minecraft:villager ~ ~0.6 ~2.4 {Tags:["pd_pelican_hb","pd_pelican_hb_f","pd_pelican_hb_new"],NoAI:1b,NoGravity:1b,Silent:1b,PersistenceRequired:1b,CanPickUpLoot:0b,DeathLootTable:"minecraft:empty",active_effects:[{id:"minecraft:invisibility",duration:-1,amplifier:0b,show_particles:0b,show_icon:0b}],attributes:[{id:"minecraft:max_health",base:400.0d},{id:"minecraft:scale",base:1.85d},{id:"minecraft:knockback_resistance",base:1.0d},{id:"minecraft:armor",base:10.0d},{id:"minecraft:armor_toughness",base:3.0d}],Health:400.0f}
summon minecraft:villager ~ ~0.8 ~-1.6 {Tags:["pd_pelican_hb","pd_pelican_hb_r","pd_pelican_hb_new"],NoAI:1b,NoGravity:1b,Silent:1b,PersistenceRequired:1b,CanPickUpLoot:0b,DeathLootTable:"minecraft:empty",active_effects:[{id:"minecraft:invisibility",duration:-1,amplifier:0b,show_particles:0b,show_icon:0b}],attributes:[{id:"minecraft:max_health",base:400.0d},{id:"minecraft:scale",base:1.95d},{id:"minecraft:knockback_resistance",base:1.0d},{id:"minecraft:armor",base:10.0d},{id:"minecraft:armor_toughness",base:3.0d}],Health:400.0f}
scoreboard players operation @e[type=villager,tag=pd_pelican_hb_new] djzc444_pd.mech_id = #next_mid djzc444_pd.mech_id

# 4 个后舱乘员位（mule 防射线自碰，后舱 100% 减伤，空中跳离自动缓降 I）
kill @e[tag=pd_pelican_sub_new]
summon minecraft:mule ~1.25 ~0.35 ~-1.1 {Tags:["pd_pelican_sub","pd_pelican_p1","pd_pelican_sub_new"],Tame:1b,NoAI:1b,Invulnerable:1b,NoGravity:1b,Silent:1b,PersistenceRequired:1b,DeathLootTable:"minecraft:empty",active_effects:[{id:"minecraft:invisibility",duration:-1,amplifier:0b,show_particles:0b,show_icon:0b}],equipment:{saddle:{id:"minecraft:saddle",count:1,components:{"minecraft:equippable":{slot:"saddle"},"minecraft:enchantments":{"minecraft:binding_curse":1},"minecraft:custom_data":{tags:["pd_pelican_saddle"]}}}},attributes:[{id:"minecraft:scale",base:1.05d},{id:"minecraft:movement_speed",base:0.0d},{id:"minecraft:jump_strength",base:0.0d}]}
summon minecraft:mule ~-1.25 ~0.35 ~-1.1 {Tags:["pd_pelican_sub","pd_pelican_p2","pd_pelican_sub_new"],Tame:1b,NoAI:1b,Invulnerable:1b,NoGravity:1b,Silent:1b,PersistenceRequired:1b,DeathLootTable:"minecraft:empty",active_effects:[{id:"minecraft:invisibility",duration:-1,amplifier:0b,show_particles:0b,show_icon:0b}],equipment:{saddle:{id:"minecraft:saddle",count:1,components:{"minecraft:equippable":{slot:"saddle"},"minecraft:enchantments":{"minecraft:binding_curse":1},"minecraft:custom_data":{tags:["pd_pelican_saddle"]}}}},attributes:[{id:"minecraft:scale",base:1.05d},{id:"minecraft:movement_speed",base:0.0d},{id:"minecraft:jump_strength",base:0.0d}]}
summon minecraft:mule ~1.25 ~0.35 ~-3.1 {Tags:["pd_pelican_sub","pd_pelican_p3","pd_pelican_sub_new"],Tame:1b,NoAI:1b,Invulnerable:1b,NoGravity:1b,Silent:1b,PersistenceRequired:1b,DeathLootTable:"minecraft:empty",active_effects:[{id:"minecraft:invisibility",duration:-1,amplifier:0b,show_particles:0b,show_icon:0b}],equipment:{saddle:{id:"minecraft:saddle",count:1,components:{"minecraft:equippable":{slot:"saddle"},"minecraft:enchantments":{"minecraft:binding_curse":1},"minecraft:custom_data":{tags:["pd_pelican_saddle"]}}}},attributes:[{id:"minecraft:scale",base:1.05d},{id:"minecraft:movement_speed",base:0.0d},{id:"minecraft:jump_strength",base:0.0d}]}
summon minecraft:mule ~-1.25 ~0.35 ~-3.1 {Tags:["pd_pelican_sub","pd_pelican_p4","pd_pelican_sub_new"],Tame:1b,NoAI:1b,Invulnerable:1b,NoGravity:1b,Silent:1b,PersistenceRequired:1b,DeathLootTable:"minecraft:empty",active_effects:[{id:"minecraft:invisibility",duration:-1,amplifier:0b,show_particles:0b,show_icon:0b}],equipment:{saddle:{id:"minecraft:saddle",count:1,components:{"minecraft:equippable":{slot:"saddle"},"minecraft:enchantments":{"minecraft:binding_curse":1},"minecraft:custom_data":{tags:["pd_pelican_saddle"]}}}},attributes:[{id:"minecraft:scale",base:1.05d},{id:"minecraft:movement_speed",base:0.0d},{id:"minecraft:jump_strength",base:0.0d}]}
scoreboard players operation @e[type=mule,tag=pd_pelican_sub_new] djzc444_pd.mech_id = #next_mid djzc444_pd.mech_id

# 加入无碰撞且开启友伤的 pd_mech_nocol 队
team join pd_mech_nocol @e[type=horse,tag=pd_pelican_fly_new,limit=1]
team join pd_mech_nocol @e[type=villager,tag=pd_pelican_hb_new]
team join pd_mech_nocol @e[type=mule,tag=pd_pelican_sub_new]

# 生成 3D 模型与独立机鼻自动机炮炮塔
kill @e[tag=pd_pelican_fly_part_new]
kill @e[tag=pd_pelican_turret_new]
function djzc444_pd:stratagem/entries/pelican_transport/model_spawn
scoreboard players operation @e[type=block_display,tag=pd_pelican_fly_part_new] djzc444_pd.mech_id = #next_mid djzc444_pd.mech_id
scoreboard players operation @e[type=block_display,tag=pd_pelican_turret_new] djzc444_pd.mech_id = #next_mid djzc444_pd.mech_id
tag @e[type=block_display,tag=pd_pelican_fly_part_new] remove pd_pelican_fly_part_new
tag @e[type=block_display,tag=pd_pelican_turret_new] remove pd_pelican_turret_new

# 生成原版冬战防空导弹锁定信标（Tag: AF，可被地对空/空空导弹锁定）
kill @e[tag=pd_pelican_lock_new]
summon minecraft:armor_stand ~ ~1.8 ~ {Tags:["pd_pelican_lock","pd_pelican_lock_new","AF"],Marker:1b,Invisible:1b,NoGravity:1b,Invulnerable:1b}
scoreboard players operation @e[type=armor_stand,tag=pd_pelican_lock_new,limit=1] djzc444_pd.mech_id = #next_mid djzc444_pd.mech_id
execute if score @s djzc444_pd.team matches 1 run team join CT @e[type=armor_stand,tag=pd_pelican_lock_new,limit=1]
execute if score @s djzc444_pd.team matches 2 run team join T @e[type=armor_stand,tag=pd_pelican_lock_new,limit=1]
tag @e[type=armor_stand,tag=pd_pelican_lock_new] remove pd_pelican_lock_new

# 孤儿清理锚点
kill @e[tag=pd_pelican_gctrl_new]
summon minecraft:interaction ~ ~8.0 ~ {Tags:["pd_pelican_gctrl","pd_pelican_gctrl_new"],width:0.5f,height:0.5f,response:0b}
scoreboard players operation @e[type=interaction,tag=pd_pelican_gctrl_new,limit=1] djzc444_pd.mech_id = #next_mid djzc444_pd.mech_id
tag @e[type=interaction,tag=pd_pelican_gctrl_new] remove pd_pelican_gctrl_new

tag @e[type=villager,tag=pd_pelican_hb_new] remove pd_pelican_hb_new
tag @e[type=mule,tag=pd_pelican_sub_new] remove pd_pelican_sub_new
tag @e[type=horse,tag=pd_pelican_fly_new] remove pd_pelican_fly_new

playsound minecraft:block.piston.extend master @a[distance=..48] ~ ~ ~ 1.0 0.75