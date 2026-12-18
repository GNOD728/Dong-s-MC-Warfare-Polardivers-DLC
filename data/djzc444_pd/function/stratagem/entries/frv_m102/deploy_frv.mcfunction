# 部署 M-102 快速侦察载具（FRV：6.8×3.6×3.2，320 HP · 甲12 · 韧4 · 5人车组：1主驾+3车厢乘员+1车尾MG-206重机枪手）
scoreboard players add #next_mid djzc444_pd.mech_id 1

kill @e[tag=pd_frv_new]
summon minecraft:horse ~ ~ ~ {Tags:["pd_frv","pd_frv_new","pd_frv_dropping"],Tame:1b,NoAI:1b,Silent:1b,PersistenceRequired:1b,DeathLootTable:"minecraft:empty",active_effects:[{id:"minecraft:invisibility",duration:-1,amplifier:0b,show_particles:0b,show_icon:0b},{id:"minecraft:resistance",duration:25,amplifier:4b,show_particles:0b,show_icon:0b}],equipment:{saddle:{id:"minecraft:saddle",count:1,components:{"minecraft:equippable":{slot:"saddle"},"minecraft:enchantments":{"minecraft:binding_curse":1},"minecraft:custom_data":{tags:["pd_frv_saddle"]}}}},attributes:[{id:"minecraft:max_health",base:320.0d},{id:"minecraft:scale",base:1.10d},{id:"minecraft:movement_speed",base:0.475d},{id:"minecraft:jump_strength",base:0.0d},{id:"minecraft:step_height",base:1.25d},{id:"minecraft:knockback_resistance",base:1.0d},{id:"minecraft:armor",base:12.0d},{id:"minecraft:armor_toughness",base:4.0d}],Health:320.0f}

scoreboard players operation @e[type=horse,tag=pd_frv_new,limit=1] djzc444_pd.mech_id = #next_mid djzc444_pd.mech_id
scoreboard players operation @e[type=horse,tag=pd_frv_new,limit=1] djzc444_pd.owner = @s djzc444_pd.owner
scoreboard players operation @e[type=horse,tag=pd_frv_new,limit=1] djzc444_pd.team = @s djzc444_pd.team
scoreboard players set @e[type=horse,tag=pd_frv_new,limit=1] djzc444_pd.fuse 10
scoreboard players set @e[type=horse,tag=pd_frv_new,limit=1] djzc444_pd.m_ar 300
scoreboard players set @e[type=horse,tag=pd_frv_new,limit=1] djzc444_pd.m_cdl 0
scoreboard players set @e[type=horse,tag=pd_frv_new,limit=1] djzc444_pd.m_cdr 0
scoreboard players set @e[type=horse,tag=pd_frv_new,limit=1] djzc444_pd.m_stomp 0

# 前/后中继受击箱（320 HP · 甲12 · 韧4，所有伤害纯 Health 扣减转发至主车体，杜绝马匹受惊停滞）
kill @e[tag=pd_frv_hb_new]
summon minecraft:villager ~ ~0.4 ~1.8 {Tags:["pd_frv_hb","pd_frv_hb_f","pd_frv_hb_new"],NoAI:1b,Silent:1b,PersistenceRequired:1b,CanPickUpLoot:0b,DeathLootTable:"minecraft:empty",active_effects:[{id:"minecraft:invisibility",duration:-1,amplifier:0b,show_particles:0b,show_icon:0b}],attributes:[{id:"minecraft:max_health",base:320.0d},{id:"minecraft:scale",base:1.6d},{id:"minecraft:knockback_resistance",base:1.0d},{id:"minecraft:armor",base:12.0d},{id:"minecraft:armor_toughness",base:4.0d}],Health:320.0f}
summon minecraft:villager ~ ~0.4 ~-1.4 {Tags:["pd_frv_hb","pd_frv_hb_r","pd_frv_hb_new"],NoAI:1b,Silent:1b,PersistenceRequired:1b,CanPickUpLoot:0b,DeathLootTable:"minecraft:empty",active_effects:[{id:"minecraft:invisibility",duration:-1,amplifier:0b,show_particles:0b,show_icon:0b}],attributes:[{id:"minecraft:max_health",base:320.0d},{id:"minecraft:scale",base:1.25d},{id:"minecraft:knockback_resistance",base:1.0d},{id:"minecraft:armor",base:12.0d},{id:"minecraft:armor_toughness",base:4.0d}],Health:320.0f}
scoreboard players operation @e[type=villager,tag=pd_frv_hb_new] djzc444_pd.mech_id = #next_mid djzc444_pd.mech_id

# 3 个车厢乘员位（前右/后左/后右，mule 防射线自碰，车内 40% 减伤，空格探头受完全伤害）+ 1 个车尾 MG-206 机枪手位（20% 减伤）
kill @e[tag=pd_frv_sub_new]
summon minecraft:mule ~-1.05 ~ ~0.45 {Tags:["pd_frv_sub","pd_frv_p1","pd_frv_sub_new"],Tame:1b,NoAI:1b,Invulnerable:1b,NoGravity:1b,Silent:1b,PersistenceRequired:1b,DeathLootTable:"minecraft:empty",active_effects:[{id:"minecraft:invisibility",duration:-1,amplifier:0b,show_particles:0b,show_icon:0b}],equipment:{saddle:{id:"minecraft:saddle",count:1,components:{"minecraft:equippable":{slot:"saddle"},"minecraft:enchantments":{"minecraft:binding_curse":1},"minecraft:custom_data":{tags:["pd_frv_saddle"]}}}},attributes:[{id:"minecraft:scale",base:1.05d},{id:"minecraft:movement_speed",base:0.0d},{id:"minecraft:jump_strength",base:0.0d}]}
summon minecraft:mule ~1.05 ~ ~-0.95 {Tags:["pd_frv_sub","pd_frv_p2","pd_frv_sub_new"],Tame:1b,NoAI:1b,Invulnerable:1b,NoGravity:1b,Silent:1b,PersistenceRequired:1b,DeathLootTable:"minecraft:empty",active_effects:[{id:"minecraft:invisibility",duration:-1,amplifier:0b,show_particles:0b,show_icon:0b}],equipment:{saddle:{id:"minecraft:saddle",count:1,components:{"minecraft:equippable":{slot:"saddle"},"minecraft:enchantments":{"minecraft:binding_curse":1},"minecraft:custom_data":{tags:["pd_frv_saddle"]}}}},attributes:[{id:"minecraft:scale",base:1.05d},{id:"minecraft:movement_speed",base:0.0d},{id:"minecraft:jump_strength",base:0.0d}]}
summon minecraft:mule ~-1.05 ~ ~-0.95 {Tags:["pd_frv_sub","pd_frv_p3","pd_frv_sub_new"],Tame:1b,NoAI:1b,Invulnerable:1b,NoGravity:1b,Silent:1b,PersistenceRequired:1b,DeathLootTable:"minecraft:empty",active_effects:[{id:"minecraft:invisibility",duration:-1,amplifier:0b,show_particles:0b,show_icon:0b}],equipment:{saddle:{id:"minecraft:saddle",count:1,components:{"minecraft:equippable":{slot:"saddle"},"minecraft:enchantments":{"minecraft:binding_curse":1},"minecraft:custom_data":{tags:["pd_frv_saddle"]}}}},attributes:[{id:"minecraft:scale",base:1.05d},{id:"minecraft:movement_speed",base:0.0d},{id:"minecraft:jump_strength",base:0.0d}]}
summon minecraft:mule ~ ~0.55 ~-2.35 {Tags:["pd_frv_sub","pd_frv_gunner","pd_frv_sub_new"],Tame:1b,NoAI:1b,Invulnerable:1b,NoGravity:1b,Silent:1b,PersistenceRequired:1b,DeathLootTable:"minecraft:empty",active_effects:[{id:"minecraft:invisibility",duration:-1,amplifier:0b,show_particles:0b,show_icon:0b}],equipment:{saddle:{id:"minecraft:saddle",count:1,components:{"minecraft:equippable":{slot:"saddle"},"minecraft:enchantments":{"minecraft:binding_curse":1},"minecraft:custom_data":{tags:["pd_frv_saddle"]}}}},attributes:[{id:"minecraft:scale",base:1.15d},{id:"minecraft:movement_speed",base:0.0d},{id:"minecraft:jump_strength",base:0.0d}]}
scoreboard players operation @e[type=mule,tag=pd_frv_sub_new] djzc444_pd.mech_id = #next_mid djzc444_pd.mech_id

# 加入无碰撞且开启友伤的 pd_mech_nocol 队
team join pd_mech_nocol @e[type=horse,tag=pd_frv_new,limit=1]
team join pd_mech_nocol @e[type=villager,tag=pd_frv_hb_new]
team join pd_mech_nocol @e[type=mule,tag=pd_frv_sub_new]

# 生成 71 部件 M-102 FRV 3D 模型
kill @e[tag=pd_frv_part_new]
function djzc444_pd:stratagem/entries/frv_m102/model_spawn
scoreboard players operation @e[type=block_display,tag=pd_frv_part_new] djzc444_pd.mech_id = #next_mid djzc444_pd.mech_id
tag @e[type=block_display,tag=pd_frv_part_new] remove pd_frv_part_new

# 生成原版冬战导弹锁定信标
kill @e[tag=pd_mech_lock_new]
summon minecraft:armor_stand ~ ~1.8 ~ {Tags:["pd_mech_lock","pd_mech_lock_new","GF"],Marker:1b,Invisible:1b,NoGravity:1b,Invulnerable:1b,OnGround:1b}
scoreboard players operation @e[type=armor_stand,tag=pd_mech_lock_new,limit=1] djzc444_pd.mech_id = #next_mid djzc444_pd.mech_id
execute if score @s djzc444_pd.team matches 1 run team join CT @e[type=armor_stand,tag=pd_mech_lock_new,limit=1]
execute if score @s djzc444_pd.team matches 2 run team join T @e[type=armor_stand,tag=pd_mech_lock_new,limit=1]
tag @e[type=armor_stand,tag=pd_mech_lock_new] remove pd_mech_lock_new

# 生成车尾 MG-206 机枪手开火捕获体
kill @e[tag=pd_frv_gctrl_new]
summon minecraft:interaction ~ ~6.0 ~ {Tags:["pd_frv_gctrl","pd_frv_gctrl_new"],width:1.5f,height:1.5f,response:0b}
scoreboard players operation @e[type=interaction,tag=pd_frv_gctrl_new,limit=1] djzc444_pd.mech_id = #next_mid djzc444_pd.mech_id
tag @e[type=interaction,tag=pd_frv_gctrl_new] remove pd_frv_gctrl_new

tag @e[type=villager,tag=pd_frv_hb_new] remove pd_frv_hb_new
tag @e[type=mule,tag=pd_frv_sub_new] remove pd_frv_sub_new
tag @e[type=horse,tag=pd_frv_new] remove pd_frv_new

playsound minecraft:block.piston.extend master @a[distance=..48] ~ ~ ~ 1.0 0.85
