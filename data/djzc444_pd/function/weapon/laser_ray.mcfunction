scoreboard players add #las_dist djzc444_pd.calc 1
# 每隔 2 格绘制高密度黄光粒子，节省客户端开销同时保持连续光束
scoreboard players operation #las_mod djzc444_pd.calc = #las_dist djzc444_pd.calc
scoreboard players operation #las_mod djzc444_pd.calc %= #2 djzc444_pd.const
execute if score #las_mod djzc444_pd.calc matches 0 run particle minecraft:dust{color:[1.0,0.92,0.15],scale:0.95} ~ ~ ~ 0.02 0.02 0.02 0 1 force

# 方块阻挡检测
execute unless block ~ ~ ~ #minecraft:replaceable run return 1

# 实体命中阻挡检测
execute as @e[tag=!pd_las_shooter,type=!minecraft:item,type=!minecraft:marker,type=!minecraft:armor_stand,type=!minecraft:block_display,type=!minecraft:item_display,type=!minecraft:text_display,type=!minecraft:experience_orb,type=!minecraft:area_effect_cloud,distance=..0.9,limit=1] run scoreboard players set #las_hit djzc444_pd.calc 1
execute if score #las_hit djzc444_pd.calc matches 1 as @e[tag=!pd_las_shooter,type=!minecraft:item,type=!minecraft:marker,type=!minecraft:armor_stand,type=!minecraft:block_display,type=!minecraft:item_display,type=!minecraft:text_display,type=!minecraft:experience_orb,type=!minecraft:area_effect_cloud,distance=..1.0,limit=1] run function djzc444_pd:weapon/laser_hit
execute if score #las_hit djzc444_pd.calc matches 1 run return 1

execute if score #las_dist djzc444_pd.calc matches 200.. run return 1
execute positioned ^ ^ ^1 run function djzc444_pd:weapon/laser_ray
