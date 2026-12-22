scoreboard players add #sc_dist djzc444_pd.calc 1
particle minecraft:dust{color:[0.15,0.65,1.0],scale:1.35} ~ ~ ~ 0.04 0.04 0.04 0 2 force
particle minecraft:soul_fire_flame ~ ~ ~ 0.02 0.02 0.02 0 1 force

# 方块阻挡检测（与解放者一致使用 #djzc444_pd:ray_pass）
execute unless block ~ ~ ~ #djzc444_pd:ray_pass run return run function djzc444_pd:weapon/scorcher_boom

# 实体包围盒命中检测（使用 dx/dy/dz 命中脚/躯干/头部）
execute positioned ~-0.45 ~-0.45 ~-0.45 as @e[dx=0.9,dy=0.9,dz=0.9,tag=!pd_scorch_shooter,tag=!pd_sentry_part,type=!#djzc444_pd:ray_ignore] unless entity @s[type=player,gamemode=spectator] run tag @s add pd_scorch_hit
execute if entity @e[tag=pd_scorch_hit,distance=..4] run scoreboard players set #sc_hit djzc444_pd.calc 2
execute if score #sc_hit djzc444_pd.calc matches 2 run return run function djzc444_pd:weapon/scorcher_boom

# 射程上限 90 格
execute if score #sc_dist djzc444_pd.calc matches 90.. run return run function djzc444_pd:weapon/scorcher_boom
execute positioned ^ ^ ^1 run function djzc444_pd:weapon/scorcher_ray
