# 部署 A/FLAM-40 火焰哨戒炮（200 HP · 35 秒寿命 · 被摧毁后 45 点爆炸伤害）
function djzc444_pd:stratagem/fx/beam_kill
scoreboard players add #next_sid djzc444_pd.sentry_id 1

kill @e[tag=pd_sentry_new]
summon minecraft:villager ~ ~ ~ {Tags:["pd_flame_sentry","pd_sentry_alive","pd_sentry_new"],NoAI:1b,Silent:1b,PersistenceRequired:1b,CanPickUpLoot:0b,DeathLootTable:"minecraft:empty",active_effects:[{id:"minecraft:invisibility",duration:-1,amplifier:0b,show_particles:0b,show_icon:0b}],attributes:[{id:"minecraft:max_health",base:200.0d},{id:"minecraft:knockback_resistance",base:1.0d}],Health:200.0f}
scoreboard players operation @e[type=villager,tag=pd_sentry_new,limit=1] djzc444_pd.sentry_id = #next_sid djzc444_pd.sentry_id
scoreboard players operation @e[type=villager,tag=pd_sentry_new,limit=1] djzc444_pd.owner = @s djzc444_pd.owner
scoreboard players operation @e[type=villager,tag=pd_sentry_new,limit=1] djzc444_pd.team = @s djzc444_pd.team
scoreboard players set @e[type=villager,tag=pd_sentry_new,limit=1] djzc444_pd.life 35
execute if score @s djzc444_pd.team matches 1 run team join CT @e[type=villager,tag=pd_sentry_new,limit=1]
execute if score @s djzc444_pd.team matches 2 run team join T @e[type=villager,tag=pd_sentry_new,limit=1]
tag @e[type=villager,tag=pd_sentry_new] remove pd_sentry_new

kill @e[tag=pd_sentry_part_new]
summon minecraft:armor_stand ~ ~ ~ {Tags:["pd_sentry_part","pd_sentry_visual","pd_sentry_part_new"],Marker:1b,NoGravity:1b,Invulnerable:1b,Silent:1b,ShowArms:1b,NoBasePlate:1b,DisabledSlots:4144959,equipment:{head:{id:"minecraft:magma_block",count:1},chest:{id:"minecraft:netherite_chestplate",count:1},legs:{id:"minecraft:golden_leggings",count:1},feet:{id:"minecraft:netherite_boots",count:1},mainhand:{id:"minecraft:blaze_rod",count:1}}}
scoreboard players operation @e[type=armor_stand,tag=pd_sentry_part_new,limit=1] djzc444_pd.sentry_id = #next_sid djzc444_pd.sentry_id
tag @e[type=armor_stand,tag=pd_sentry_part_new] remove pd_sentry_part_new

# 摧毁殉爆检测锚点（本体被击毁时触发 45 伤爆炸）
kill @e[tag=pd_fs_ctrl_new]
summon minecraft:interaction ~ ~ ~ {Tags:["pd_fs_ctrl","pd_fs_ctrl_new"],width:0.2f,height:0.2f,response:0b}
scoreboard players operation @e[type=interaction,tag=pd_fs_ctrl_new,limit=1] djzc444_pd.sentry_id = #next_sid djzc444_pd.sentry_id
tag @e[type=interaction,tag=pd_fs_ctrl_new] remove pd_fs_ctrl_new

playsound minecraft:block.anvil.land master @a[distance=..32] ~ ~ ~ 0.9 1.1
kill @s
