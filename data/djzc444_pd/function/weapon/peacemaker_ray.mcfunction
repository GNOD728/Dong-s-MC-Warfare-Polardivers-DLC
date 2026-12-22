scoreboard players add #pm_dist djzc444_pd.calc 1
execute unless block ~ ~ ~ #djzc444_pd:ray_pass run return run particle minecraft:crit ~ ~ ~ 0.1 0.1 0.1 0.05 4 force
particle minecraft:dust{color:[1.0,0.85,0.2],scale:0.45} ~ ~ ~ 0 0 0 0 1 force

# 实体包围盒命中检测
execute positioned ~-0.4 ~-0.4 ~-0.4 as @e[dx=0.8,dy=0.8,dz=0.8,tag=!pd_peace_shooter,tag=!pd_sentry_part,type=!#djzc444_pd:ray_ignore] unless entity @s[type=player,gamemode=spectator] run tag @s add pd_peace_hit
execute if entity @e[tag=pd_peace_hit,distance=..4] run return run function djzc444_pd:weapon/peacemaker_hit

execute if score #pm_dist djzc444_pd.calc matches 60.. run return 1
execute positioned ^ ^ ^0.75 run function djzc444_pd:weapon/peacemaker_ray
