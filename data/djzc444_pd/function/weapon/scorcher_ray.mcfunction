scoreboard players add #sc_dist djzc444_pd.calc 1
particle minecraft:dust{color:[0.15,0.65,1.0],scale:1.2} ~ ~ ~ 0.04 0.04 0.04 0 2 force
particle minecraft:soul_fire_flame ~ ~ ~ 0.02 0.02 0.02 0 1 force

# 检测固体方块阻挡
execute unless block ~ ~ ~ #minecraft:replaceable run scoreboard players set #sc_hit djzc444_pd.calc 1
execute if score #sc_hit djzc444_pd.calc matches 1 run return run function djzc444_pd:weapon/scorcher_boom

# 检测实体命中
execute as @e[tag=!pd_scorch_shooter,type=!minecraft:item,type=!minecraft:marker,type=!minecraft:armor_stand,type=!minecraft:block_display,type=!minecraft:item_display,type=!minecraft:text_display,type=!minecraft:experience_orb,type=!minecraft:area_effect_cloud,distance=..1.1,limit=1] run scoreboard players set #sc_hit djzc444_pd.calc 2
execute if score #sc_hit djzc444_pd.calc matches 2 run return run function djzc444_pd:weapon/scorcher_boom

# 射程上限 90 格
execute if score #sc_dist djzc444_pd.calc matches 90.. run return run function djzc444_pd:weapon/scorcher_boom
execute positioned ^ ^ ^1 run function djzc444_pd:weapon/scorcher_ray
