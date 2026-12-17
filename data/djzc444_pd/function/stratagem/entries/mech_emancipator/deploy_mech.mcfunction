# 部署大型 EXO-49 解放者外骨骼（~6×4.8×4.8 体型，全程 NoAI:1b 垂直受控降落 5 格，绝不往后滑动/乱跑）：
scoreboard players add #next_mid djzc444_pd.mech_id 1

kill @e[tag=pd_mech_new]
summon minecraft:horse ~ ~ ~ {Tags:["pd_mech","pd_mech_new","pd_mech_dropping","pd_ok_al","pd_ok_ar","pd_ok_ll","pd_ok_lr"],Tame:1b,NoAI:1b,Silent:1b,PersistenceRequired:1b,DeathLootTable:"minecraft:empty",active_effects:[{id:"minecraft:invisibility",duration:-1,amplifier:0b,show_particles:0b,show_icon:0b},{id:"minecraft:resistance",duration:25,amplifier:4b,show_particles:0b,show_icon:0b}],equipment:{saddle:{id:"minecraft:saddle",count:1,components:{"minecraft:equippable":{slot:"saddle"},"minecraft:enchantments":{"minecraft:binding_curse":1},"minecraft:custom_data":{tags:["pd_mech_saddle"]}}}},attributes:[{id:"minecraft:max_health",base:300.0d},{id:"minecraft:scale",base:1.65d},{id:"minecraft:movement_speed",base:0.102d},{id:"minecraft:jump_strength",base:0.18d},{id:"minecraft:step_height",base:1.3d},{id:"minecraft:knockback_resistance",base:1.0d},{id:"minecraft:armor",base:20.0d},{id:"minecraft:armor_toughness",base:8.0d}],Health:300.0f}

scoreboard players operation @e[type=horse,tag=pd_mech_new,limit=1] djzc444_pd.mech_id = #next_mid djzc444_pd.mech_id
scoreboard players operation @e[type=horse,tag=pd_mech_new,limit=1] djzc444_pd.owner = @s djzc444_pd.owner
scoreboard players operation @e[type=horse,tag=pd_mech_new,limit=1] djzc444_pd.team = @s djzc444_pd.team
scoreboard players set @e[type=horse,tag=pd_mech_new,limit=1] djzc444_pd.fuse 10
scoreboard players set @e[type=horse,tag=pd_mech_new,limit=1] djzc444_pd.m_al 100
scoreboard players set @e[type=horse,tag=pd_mech_new,limit=1] djzc444_pd.m_ar 100
scoreboard players set @e[type=horse,tag=pd_mech_new,limit=1] djzc444_pd.m_cdl 0
scoreboard players set @e[type=horse,tag=pd_mech_new,limit=1] djzc444_pd.m_cdr 0
scoreboard players set @e[type=horse,tag=pd_mech_new,limit=1] djzc444_pd.m_stomp 0
scoreboard players set @e[type=horse,tag=pd_mech_new,limit=1] djzc444_pd.m_legs 2

# 4 个独立受击部位 + 1 个中心躯干中继受击箱（永久真隐身·护甲+韧性+血量：躯干 300 HP·甲20韧8 / 左/右臂 180 HP·甲18韧6 / 左/右腿 150 HP·甲18韧6）
kill @e[tag=pd_mech_hb_new]
summon minecraft:villager ~ ~0.4 ~ {Tags:["pd_mech_hb","pd_mech_hb_body","pd_mech_hb_new"],NoAI:1b,Silent:1b,PersistenceRequired:1b,CanPickUpLoot:0b,DeathLootTable:"minecraft:empty",active_effects:[{id:"minecraft:invisibility",duration:-1,amplifier:0b,show_particles:0b,show_icon:0b}],attributes:[{id:"minecraft:max_health",base:300.0d},{id:"minecraft:scale",base:0.06d},{id:"minecraft:knockback_resistance",base:1.0d},{id:"minecraft:armor",base:20.0d},{id:"minecraft:armor_toughness",base:8.0d}],Health:300.0f}
summon minecraft:villager ~2.1 ~2.4 ~0.8 {Tags:["pd_mech_hb","pd_mech_hb_al","pd_mech_hb_new"],NoAI:1b,Silent:1b,PersistenceRequired:1b,CanPickUpLoot:0b,DeathLootTable:"minecraft:empty",active_effects:[{id:"minecraft:invisibility",duration:-1,amplifier:0b,show_particles:0b,show_icon:0b}],attributes:[{id:"minecraft:max_health",base:180.0d},{id:"minecraft:scale",base:1.75d},{id:"minecraft:knockback_resistance",base:1.0d},{id:"minecraft:armor",base:18.0d},{id:"minecraft:armor_toughness",base:6.0d}],Health:180.0f}
summon minecraft:villager ~-2.1 ~2.4 ~0.8 {Tags:["pd_mech_hb","pd_mech_hb_ar","pd_mech_hb_new"],NoAI:1b,Silent:1b,PersistenceRequired:1b,CanPickUpLoot:0b,DeathLootTable:"minecraft:empty",active_effects:[{id:"minecraft:invisibility",duration:-1,amplifier:0b,show_particles:0b,show_icon:0b}],attributes:[{id:"minecraft:max_health",base:180.0d},{id:"minecraft:scale",base:1.75d},{id:"minecraft:knockback_resistance",base:1.0d},{id:"minecraft:armor",base:18.0d},{id:"minecraft:armor_toughness",base:6.0d}],Health:180.0f}
summon minecraft:villager ~1.15 ~ ~-0.15 {Tags:["pd_mech_hb","pd_mech_hb_ll","pd_mech_hb_new"],NoAI:1b,Silent:1b,PersistenceRequired:1b,CanPickUpLoot:0b,DeathLootTable:"minecraft:empty",active_effects:[{id:"minecraft:invisibility",duration:-1,amplifier:0b,show_particles:0b,show_icon:0b}],attributes:[{id:"minecraft:max_health",base:150.0d},{id:"minecraft:scale",base:1.7d},{id:"minecraft:knockback_resistance",base:1.0d},{id:"minecraft:armor",base:18.0d},{id:"minecraft:armor_toughness",base:6.0d}],Health:150.0f}
summon minecraft:villager ~-1.15 ~ ~-0.15 {Tags:["pd_mech_hb","pd_mech_hb_lr","pd_mech_hb_new"],NoAI:1b,Silent:1b,PersistenceRequired:1b,CanPickUpLoot:0b,DeathLootTable:"minecraft:empty",active_effects:[{id:"minecraft:invisibility",duration:-1,amplifier:0b,show_particles:0b,show_icon:0b}],attributes:[{id:"minecraft:max_health",base:150.0d},{id:"minecraft:scale",base:1.7d},{id:"minecraft:knockback_resistance",base:1.0d},{id:"minecraft:armor",base:18.0d},{id:"minecraft:armor_toughness",base:6.0d}],Health:150.0f}
scoreboard players operation @e[type=villager,tag=pd_mech_hb_new] djzc444_pd.mech_id = #next_mid djzc444_pd.mech_id

# 加入无碰撞且开启友伤的 pd_mech_nocol 队：彻底消除四肢受击体挤压主体马，同时确保敌我火力（含友军误射）皆可摧毁机甲
team join pd_mech_nocol @e[type=horse,tag=pd_mech_new,limit=1]
team join pd_mech_nocol @e[type=villager,tag=pd_mech_hb_new]

# 生成大型高精 EXO-49 3D 模型（GPT-6.3-Astra）
kill @e[tag=pd_mech_part_new]
function djzc444_pd:stratagem/entries/mech_emancipator/model_spawn
scoreboard players operation @e[type=block_display,tag=pd_mech_part_new] djzc444_pd.mech_id = #next_mid djzc444_pd.mech_id
tag @e[type=block_display,tag=pd_mech_part_new] remove pd_mech_part_new

# 生成原版冬战导弹锁定信标（Marker 盔甲架，带 GF 标签 + OnGround:1b + 继承呼叫者阵营 CT/T，兼容 Tag 与 Predicate 双制导模式）
kill @e[tag=pd_mech_lock_new]
summon minecraft:armor_stand ~ ~1.6 ~ {Tags:["pd_mech_lock","pd_mech_lock_new","GF"],Marker:1b,Invisible:1b,NoGravity:1b,Invulnerable:1b,OnGround:1b}
scoreboard players operation @e[type=armor_stand,tag=pd_mech_lock_new,limit=1] djzc444_pd.mech_id = #next_mid djzc444_pd.mech_id
execute if score @s djzc444_pd.team matches 1 run team join CT @e[type=armor_stand,tag=pd_mech_lock_new,limit=1]
execute if score @s djzc444_pd.team matches 2 run team join T @e[type=armor_stand,tag=pd_mech_lock_new,limit=1]
tag @e[type=armor_stand,tag=pd_mech_lock_new] remove pd_mech_lock_new

# 生成左右键开火捕获体（平时停在机甲上方 6.0 格避免挡住右键登机）
kill @e[tag=pd_mech_ctrl_new]
summon minecraft:interaction ~ ~6.0 ~ {Tags:["pd_mech_ctrl","pd_mech_ctrl_new"],width:1.1f,height:1.1f,response:0b}
scoreboard players operation @e[type=interaction,tag=pd_mech_ctrl_new,limit=1] djzc444_pd.mech_id = #next_mid djzc444_pd.mech_id
tag @e[type=interaction,tag=pd_mech_ctrl_new] remove pd_mech_ctrl_new

tag @e[type=villager,tag=pd_mech_hb_new] remove pd_mech_hb_new
tag @e[type=horse,tag=pd_mech_new] remove pd_mech_new

playsound minecraft:block.piston.extend master @a[distance=..48] ~ ~ ~ 1.0 0.7
