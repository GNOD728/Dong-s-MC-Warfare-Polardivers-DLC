scoreboard players add #pm_dist djzc444_pd.calc 1
particle minecraft:crit ~ ~ ~ 0.02 0.02 0.02 0 1 force
execute unless block ~ ~ ~ #minecraft:replaceable run return 1
execute as @e[tag=!pd_peace_shooter,type=!minecraft:item,type=!minecraft:marker,type=!minecraft:armor_stand,type=!minecraft:block_display,type=!minecraft:item_display,type=!minecraft:text_display,type=!minecraft:experience_orb,type=!minecraft:area_effect_cloud,distance=..0.9,limit=1] run return run damage @s 10 minecraft:player_attack by @a[tag=pd_peace_shooter,limit=1]
execute if score #pm_dist djzc444_pd.calc matches 60.. run return 1
execute positioned ^ ^ ^1 run function djzc444_pd:weapon/peacemaker_ray
