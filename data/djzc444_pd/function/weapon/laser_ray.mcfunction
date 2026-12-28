scoreboard players add #las_dist djzc444_pd.calc 1
# 视觉光束参考解放者右手枪口偏移 (^-0.28 ^-0.18)，在前 6 格平滑收敛至准星中心；伤害判定始终沿准星零偏差
execute if score #las_dist djzc444_pd.calc matches 1 run particle minecraft:dust{color:[1.0,0.92,0.15],scale:1.1} ^-0.28 ^-0.18 ^0 0.02 0.02 0.02 0 1 force
execute if score #las_dist djzc444_pd.calc matches 1 run particle minecraft:end_rod ^-0.28 ^-0.18 ^0 0.01 0.01 0.01 0.005 1 force
execute if score #las_dist djzc444_pd.calc matches 2 run particle minecraft:dust{color:[1.0,0.92,0.15],scale:1.25} ^-0.22 ^-0.14 ^0 0.02 0.02 0.02 0 1 force
execute if score #las_dist djzc444_pd.calc matches 3 run particle minecraft:dust{color:[1.0,0.92,0.15],scale:1.4} ^-0.16 ^-0.10 ^0 0.02 0.02 0.02 0 1 force
execute if score #las_dist djzc444_pd.calc matches 4 run particle minecraft:dust{color:[1.0,0.92,0.15],scale:1.5} ^-0.11 ^-0.07 ^0 0.02 0.02 0.02 0 1 force
execute if score #las_dist djzc444_pd.calc matches 5 run particle minecraft:dust{color:[1.0,0.92,0.15],scale:1.6} ^-0.07 ^-0.04 ^0 0.03 0.03 0.03 0 1 force
execute if score #las_dist djzc444_pd.calc matches 6 run particle minecraft:dust{color:[1.0,0.92,0.15],scale:1.65} ^-0.03 ^-0.02 ^0 0.03 0.03 0.03 0 1 force
execute if score #las_dist djzc444_pd.calc matches 7.. run particle minecraft:dust{color:[1.0,0.92,0.15],scale:1.7} ~ ~ ~ 0.03 0.03 0.03 0 1 force
scoreboard players operation #las_mod djzc444_pd.calc = #las_dist djzc444_pd.calc
scoreboard players operation #las_mod djzc444_pd.calc %= #3 djzc444_pd.const
execute if score #las_dist djzc444_pd.calc matches 7.. if score #las_mod djzc444_pd.calc matches 0 run particle minecraft:end_rod ~ ~ ~ 0.03 0.03 0.03 0.005 1 force

# 方块阻挡检测（与解放者一致使用 #djzc444_pd:ray_pass）
execute unless block ~ ~ ~ #djzc444_pd:ray_pass run return run particle minecraft:flame ~ ~ ~ 0.12 0.12 0.12 0.04 4 force

# 实体包围盒命中检测（dx/dy/dz=1.2 提高移动目标命中率）
execute positioned ~-0.6 ~-0.6 ~-0.6 as @e[dx=1.2,dy=1.2,dz=1.2,tag=!pd_las_shooter,tag=!pd_sentry_part,type=!#djzc444_pd:ray_ignore] unless entity @s[type=player,gamemode=spectator] run tag @s add pd_las_hit
execute if entity @e[tag=pd_las_hit,distance=..4] run return run function djzc444_pd:weapon/laser_hit

execute if score #las_dist djzc444_pd.calc matches 200.. run return 1
execute positioned ^ ^ ^1 run function djzc444_pd:weapon/laser_ray
