# 部署 TD-220 堡垒坦克歼击车（12.5×6.0×4.5，全局 800 HP · 护甲 18 · 韧性 9 · 3人车组：1主驾+2副驾）
scoreboard players add #next_mid djzc444_pd.mech_id 1

kill @e[tag=pd_bastion_new]
# 主驾驶位底盘马：scale 下调至 1.65，使驾驶员完整坐进蓝色玻璃观察窗内并被装甲车体完全包裹
summon minecraft:horse ~ ~ ~ {Tags:["pd_bastion","pd_bastion_new","pd_bastion_dropping"],Tame:1b,NoAI:1b,Silent:1b,PersistenceRequired:1b,DeathLootTable:"minecraft:empty",active_effects:[{id:"minecraft:invisibility",duration:-1,amplifier:0b,show_particles:0b,show_icon:0b},{id:"minecraft:resistance",duration:25,amplifier:4b,show_particles:0b,show_icon:0b}],equipment:{saddle:{id:"minecraft:saddle",count:1,components:{"minecraft:equippable":{slot:"saddle"},"minecraft:enchantments":{"minecraft:binding_curse":1},"minecraft:custom_data":{tags:["pd_bastion_saddle"]}}}},attributes:[{id:"minecraft:max_health",base:800.0d},{id:"minecraft:scale",base:1.65d},{id:"minecraft:movement_speed",base:0.088d},{id:"minecraft:jump_strength",base:0.0d},{id:"minecraft:step_height",base:1.3d},{id:"minecraft:knockback_resistance",base:1.0d},{id:"minecraft:armor",base:18.0d},{id:"minecraft:armor_toughness",base:9.0d}],Health:800.0f}

scoreboard players operation @e[type=horse,tag=pd_bastion_new,limit=1] djzc444_pd.mech_id = #next_mid djzc444_pd.mech_id
scoreboard players operation @e[type=horse,tag=pd_bastion_new,limit=1] djzc444_pd.owner = @s djzc444_pd.owner
scoreboard players operation @e[type=horse,tag=pd_bastion_new,limit=1] djzc444_pd.team = @s djzc444_pd.team
scoreboard players set @e[type=horse,tag=pd_bastion_new,limit=1] djzc444_pd.fuse 12
scoreboard players set @e[type=horse,tag=pd_bastion_new,limit=1] djzc444_pd.m_al 25
scoreboard players set @e[type=horse,tag=pd_bastion_new,limit=1] djzc444_pd.m_ar 400
scoreboard players set @e[type=horse,tag=pd_bastion_new,limit=1] djzc444_pd.m_flags 6
scoreboard players set @e[type=horse,tag=pd_bastion_new,limit=1] djzc444_pd.m_cdl 0
scoreboard players set @e[type=horse,tag=pd_bastion_new,limit=1] djzc444_pd.m_cdr 0
scoreboard players set @e[type=horse,tag=pd_bastion_new,limit=1] djzc444_pd.m_legs 0
scoreboard players set @e[type=horse,tag=pd_bastion_new,limit=1] djzc444_pd.m_stomp 0
scoreboard players set @e[type=horse,tag=pd_bastion_new,limit=1] djzc444_pd.orient 0

# 前中后车体统一伤害中继受击箱（匹配 12.5×6.0×4.5 巨型车体，800 HP · 甲18 · 韧9，所有伤害纯扣血实时转发至主车体 800 HP 血池）
kill @e[tag=pd_bastion_hb_new]
summon minecraft:villager ~ ~0.4 ~3.2 {Tags:["pd_bastion_hb","pd_bastion_hb_f","pd_bastion_hb_new"],NoAI:1b,Silent:1b,PersistenceRequired:1b,CanPickUpLoot:0b,DeathLootTable:"minecraft:empty",active_effects:[{id:"minecraft:invisibility",duration:-1,amplifier:0b,show_particles:0b,show_icon:0b}],attributes:[{id:"minecraft:max_health",base:800.0d},{id:"minecraft:scale",base:2.5d},{id:"minecraft:knockback_resistance",base:1.0d},{id:"minecraft:armor",base:18.0d},{id:"minecraft:armor_toughness",base:9.0d}],Health:800.0f}
summon minecraft:villager ~ ~0.4 ~ {Tags:["pd_bastion_hb","pd_bastion_hb_c","pd_bastion_hb_new"],NoAI:1b,Silent:1b,PersistenceRequired:1b,CanPickUpLoot:0b,DeathLootTable:"minecraft:empty",active_effects:[{id:"minecraft:invisibility",duration:-1,amplifier:0b,show_particles:0b,show_icon:0b}],attributes:[{id:"minecraft:max_health",base:800.0d},{id:"minecraft:scale",base:0.06d},{id:"minecraft:knockback_resistance",base:1.0d},{id:"minecraft:armor",base:18.0d},{id:"minecraft:armor_toughness",base:9.0d}],Health:800.0f}
summon minecraft:villager ~ ~0.4 ~-3.4 {Tags:["pd_bastion_hb","pd_bastion_hb_r","pd_bastion_hb_new"],NoAI:1b,Silent:1b,PersistenceRequired:1b,CanPickUpLoot:0b,DeathLootTable:"minecraft:empty",active_effects:[{id:"minecraft:invisibility",duration:-1,amplifier:0b,show_particles:0b,show_icon:0b}],attributes:[{id:"minecraft:max_health",base:800.0d},{id:"minecraft:scale",base:2.5d},{id:"minecraft:knockback_resistance",base:1.0d},{id:"minecraft:armor",base:18.0d},{id:"minecraft:armor_toughness",base:9.0d}],Health:800.0f}
scoreboard players operation @e[type=villager,tag=pd_bastion_hb_new] djzc444_pd.mech_id = #next_mid djzc444_pd.mech_id

# 左右双副驾驶位（参考潜兵原著后置战斗室两侧乘员舱：默认缩回舱内无敌，按住空格探出头自由攻击且可受击）
kill @e[tag=pd_bastion_sub_new]
summon minecraft:mule ~1.6 ~ ~-2.6 {Tags:["pd_bastion_sub","pd_bastion_sub_l","pd_bastion_sub_new"],Tame:1b,NoAI:1b,Invulnerable:1b,NoGravity:1b,Silent:1b,PersistenceRequired:1b,DeathLootTable:"minecraft:empty",active_effects:[{id:"minecraft:invisibility",duration:-1,amplifier:0b,show_particles:0b,show_icon:0b}],equipment:{saddle:{id:"minecraft:saddle",count:1,components:{"minecraft:equippable":{slot:"saddle"},"minecraft:enchantments":{"minecraft:binding_curse":1},"minecraft:custom_data":{tags:["pd_bastion_saddle"]}}}},attributes:[{id:"minecraft:scale",base:1.65d},{id:"minecraft:movement_speed",base:0.0d},{id:"minecraft:jump_strength",base:0.0d}]}
summon minecraft:mule ~-1.6 ~ ~-2.6 {Tags:["pd_bastion_sub","pd_bastion_sub_r","pd_bastion_sub_new"],Tame:1b,NoAI:1b,Invulnerable:1b,NoGravity:1b,Silent:1b,PersistenceRequired:1b,DeathLootTable:"minecraft:empty",active_effects:[{id:"minecraft:invisibility",duration:-1,amplifier:0b,show_particles:0b,show_icon:0b}],equipment:{saddle:{id:"minecraft:saddle",count:1,components:{"minecraft:equippable":{slot:"saddle"},"minecraft:enchantments":{"minecraft:binding_curse":1},"minecraft:custom_data":{tags:["pd_bastion_saddle"]}}}},attributes:[{id:"minecraft:scale",base:1.65d},{id:"minecraft:movement_speed",base:0.0d},{id:"minecraft:jump_strength",base:0.0d}]}
scoreboard players operation @e[type=mule,tag=pd_bastion_sub_new] djzc444_pd.mech_id = #next_mid djzc444_pd.mech_id

# 加入无碰撞且开启友伤的 pd_mech_nocol 队
team join pd_mech_nocol @e[type=horse,tag=pd_bastion_new,limit=1]
team join pd_mech_nocol @e[type=villager,tag=pd_bastion_hb_new]
team join pd_mech_nocol @e[type=mule,tag=pd_bastion_sub_new]

# 生成 GPT-6.3-Astra 135 部件高精堡垒 3D 模型
kill @e[tag=pd_bastion_part_new]
function djzc444_pd:stratagem/entries/tank_bastion/model_spawn
scoreboard players operation @e[type=block_display,tag=pd_bastion_part_new] djzc444_pd.mech_id = #next_mid djzc444_pd.mech_id
tag @e[type=block_display,tag=pd_bastion_part_new] remove pd_bastion_part_new

# 生成原版冬战导弹锁定信标
kill @e[tag=pd_mech_lock_new]
summon minecraft:armor_stand ~ ~2.2 ~ {Tags:["pd_mech_lock","pd_mech_lock_new","GF"],Marker:1b,Invisible:1b,NoGravity:1b,Invulnerable:1b,OnGround:1b}
scoreboard players operation @e[type=armor_stand,tag=pd_mech_lock_new,limit=1] djzc444_pd.mech_id = #next_mid djzc444_pd.mech_id
execute if score @s djzc444_pd.team matches 1 run team join CT @e[type=armor_stand,tag=pd_mech_lock_new,limit=1]
execute if score @s djzc444_pd.team matches 2 run team join T @e[type=armor_stand,tag=pd_mech_lock_new,limit=1]
tag @e[type=armor_stand,tag=pd_mech_lock_new] remove pd_mech_lock_new

# 生成主驾驶左右键开火捕获体
kill @e[tag=pd_bastion_ctrl_new]
summon minecraft:interaction ~ ~6.0 ~ {Tags:["pd_bastion_ctrl","pd_bastion_ctrl_new"],width:1.1f,height:1.1f,response:0b}
scoreboard players operation @e[type=interaction,tag=pd_bastion_ctrl_new,limit=1] djzc444_pd.mech_id = #next_mid djzc444_pd.mech_id
tag @e[type=interaction,tag=pd_bastion_ctrl_new] remove pd_bastion_ctrl_new

tag @e[type=villager,tag=pd_bastion_hb_new] remove pd_bastion_hb_new
tag @e[type=mule,tag=pd_bastion_sub_new] remove pd_bastion_sub_new
tag @e[type=horse,tag=pd_bastion_new] remove pd_bastion_new

playsound minecraft:block.piston.extend master @a[distance=..48] ~ ~ ~ 1.0 0.6
