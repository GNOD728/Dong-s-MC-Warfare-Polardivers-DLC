# 捕获新丢出的 G-12 高爆弹（3s = 60 tick 引信）
execute as @e[type=minecraft:snowball,tag=!pd_g_tracked,nbt={Item:{components:{"minecraft:custom_data":{tags:["pd_gren_he"]}}}}] at @s run summon minecraft:marker ~ ~ ~ {Tags:["pd_g_he_live","pd_g_new"]}
execute as @e[type=minecraft:marker,tag=pd_g_new] run scoreboard players set @s djzc444_pd.g_timer 60
tag @e[type=minecraft:marker,tag=pd_g_new] remove pd_g_new
execute as @e[type=minecraft:snowball,tag=!pd_g_tracked,nbt={Item:{components:{"minecraft:custom_data":{tags:["pd_gren_he"]}}}}] run tag @s add pd_g_he_s
execute as @e[type=minecraft:snowball,tag=!pd_g_tracked,nbt={Item:{components:{"minecraft:custom_data":{tags:["pd_gren_he"]}}}}] run tag @s add pd_g_tracked

# 捕获新丢出的 G-4 毒气榴弹（2.5s = 50 tick 引信）
execute as @e[type=minecraft:snowball,tag=!pd_g_tracked,nbt={Item:{components:{"minecraft:custom_data":{tags:["pd_gren_gas"]}}}}] at @s run summon minecraft:marker ~ ~ ~ {Tags:["pd_g_gas_live","pd_g_new"]}
execute as @e[type=minecraft:marker,tag=pd_g_new] run scoreboard players set @s djzc444_pd.g_timer 50
tag @e[type=minecraft:marker,tag=pd_g_new] remove pd_g_new
execute as @e[type=minecraft:snowball,tag=!pd_g_tracked,nbt={Item:{components:{"minecraft:custom_data":{tags:["pd_gren_gas"]}}}}] run tag @s add pd_g_gas_s
execute as @e[type=minecraft:snowball,tag=!pd_g_tracked,nbt={Item:{components:{"minecraft:custom_data":{tags:["pd_gren_gas"]}}}}] run tag @s add pd_g_tracked

# 活跃 G-12 引信倒计时（追踪雪球，落地后高亮红光脉冲圈 + 倒计时滴滴声）
execute as @e[type=minecraft:marker,tag=pd_g_he_live] at @s if entity @e[type=minecraft:snowball,tag=pd_g_he_s,distance=..2.8] run tp @s @n[type=minecraft:snowball,tag=pd_g_he_s,distance=..2.8]
execute as @e[type=minecraft:marker,tag=pd_g_he_live] at @s run particle minecraft:dust{color:[1.0,0.15,0.1],scale:1.6} ~ ~0.25 ~ 0.12 0.12 0.12 0 4 force
execute as @e[type=minecraft:marker,tag=pd_g_he_live] at @s run particle minecraft:flame ~ ~0.2 ~ 0.1 0.08 0.1 0.02 2 force
execute as @e[type=minecraft:marker,tag=pd_g_he_live,scores={djzc444_pd.g_timer=60}] at @s run playsound minecraft:block.note_block.pling master @a[distance=..24] ~ ~ ~ 1.0 1.2
execute as @e[type=minecraft:marker,tag=pd_g_he_live,scores={djzc444_pd.g_timer=40}] at @s run playsound minecraft:block.note_block.pling master @a[distance=..24] ~ ~ ~ 1.0 1.4
execute as @e[type=minecraft:marker,tag=pd_g_he_live,scores={djzc444_pd.g_timer=20}] at @s run playsound minecraft:block.note_block.pling master @a[distance=..24] ~ ~ ~ 1.1 1.7
execute as @e[type=minecraft:marker,tag=pd_g_he_live,scores={djzc444_pd.g_timer=10}] at @s run playsound minecraft:block.note_block.pling master @a[distance=..24] ~ ~ ~ 1.2 2.0
execute as @e[type=minecraft:marker,tag=pd_g_he_live,scores={djzc444_pd.g_timer=..30}] at @s run particle minecraft:dust{color:[1.0,0.2,0.05],scale:1.8} ~ ~0.15 ~ 1.8 0.05 1.8 0 12 force
execute as @e[type=minecraft:marker,tag=pd_g_he_live] run scoreboard players remove @s djzc444_pd.g_timer 1
execute as @e[type=minecraft:marker,tag=pd_g_he_live,scores={djzc444_pd.g_timer=..0}] at @s run function djzc444_pd:weapon/g12_detonate

# 活跃 G-4 引信倒计时（高亮荧光绿脉冲圈 + 倒计时滴滴声）
execute as @e[type=minecraft:marker,tag=pd_g_gas_live] at @s if entity @e[type=minecraft:snowball,tag=pd_g_gas_s,distance=..2.8] run tp @s @n[type=minecraft:snowball,tag=pd_g_gas_s,distance=..2.8]
execute as @e[type=minecraft:marker,tag=pd_g_gas_live] at @s run particle minecraft:dust{color:[0.35,1.0,0.15],scale:1.7} ~ ~0.25 ~ 0.14 0.14 0.14 0 4 force
execute as @e[type=minecraft:marker,tag=pd_g_gas_live,scores={djzc444_pd.g_timer=45}] at @s run playsound minecraft:block.note_block.pling master @a[distance=..24] ~ ~ ~ 1.0 1.1
execute as @e[type=minecraft:marker,tag=pd_g_gas_live,scores={djzc444_pd.g_timer=30}] at @s run playsound minecraft:block.note_block.pling master @a[distance=..24] ~ ~ ~ 1.0 1.3
execute as @e[type=minecraft:marker,tag=pd_g_gas_live,scores={djzc444_pd.g_timer=15}] at @s run playsound minecraft:block.note_block.pling master @a[distance=..24] ~ ~ ~ 1.1 1.6
execute as @e[type=minecraft:marker,tag=pd_g_gas_live,scores={djzc444_pd.g_timer=..25}] at @s run particle minecraft:dust{color:[0.45,0.95,0.2],scale:1.8} ~ ~0.15 ~ 2.2 0.05 2.2 0 14 force
execute as @e[type=minecraft:marker,tag=pd_g_gas_live] run scoreboard players remove @s djzc444_pd.g_timer 1
execute as @e[type=minecraft:marker,tag=pd_g_gas_live,scores={djzc444_pd.g_timer=..0}] at @s run function djzc444_pd:weapon/g4_detonate

# 活跃 G-4 毒气云持续伤害（半径 7m，高 2.5m）
execute as @e[type=minecraft:marker,tag=pd_g_gas_cloud] at @s run function djzc444_pd:weapon/g4_cloud_tick
