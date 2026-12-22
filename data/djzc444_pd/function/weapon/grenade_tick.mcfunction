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

# 活跃 G-12 引信倒计时（追踪飞行中的雪球，落地后原地倒数至 0 引爆）
execute as @e[type=minecraft:marker,tag=pd_g_he_live] at @s if entity @e[type=minecraft:snowball,tag=pd_g_he_s,distance=..2.8] run tp @s @n[type=minecraft:snowball,tag=pd_g_he_s,distance=..2.8]
execute as @e[type=minecraft:marker,tag=pd_g_he_live] at @s run particle minecraft:smoke ~ ~0.15 ~ 0.05 0.05 0.05 0.01 1 force
execute as @e[type=minecraft:marker,tag=pd_g_he_live] run scoreboard players remove @s djzc444_pd.g_timer 1
execute as @e[type=minecraft:marker,tag=pd_g_he_live,scores={djzc444_pd.g_timer=..0}] at @s run function djzc444_pd:weapon/g12_detonate

# 活跃 G-4 引信倒计时
execute as @e[type=minecraft:marker,tag=pd_g_gas_live] at @s if entity @e[type=minecraft:snowball,tag=pd_g_gas_s,distance=..2.8] run tp @s @n[type=minecraft:snowball,tag=pd_g_gas_s,distance=..2.8]
execute as @e[type=minecraft:marker,tag=pd_g_gas_live] at @s run particle minecraft:dust{color:[0.45,0.95,0.2],scale:0.8} ~ ~0.15 ~ 0.05 0.05 0.05 0 1 force
execute as @e[type=minecraft:marker,tag=pd_g_gas_live] run scoreboard players remove @s djzc444_pd.g_timer 1
execute as @e[type=minecraft:marker,tag=pd_g_gas_live,scores={djzc444_pd.g_timer=..0}] at @s run function djzc444_pd:weapon/g4_detonate

# 活跃 G-4 毒气云持续伤害（半径 7m，高 2.5m）
execute as @e[type=minecraft:marker,tag=pd_g_gas_cloud] at @s run function djzc444_pd:weapon/g4_cloud_tick
