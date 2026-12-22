scoreboard players add #las_dist djzc444_pd.calc 1
# 参考轨道激光的高亮加粗黄色光束（每格渲染，无断层）
particle minecraft:dust{color:[1.0,0.92,0.15],scale:1.7} ~ ~ ~ 0.03 0.03 0.03 0 1 force
scoreboard players operation #las_mod djzc444_pd.calc = #las_dist djzc444_pd.calc
scoreboard players operation #las_mod djzc444_pd.calc %= #3 djzc444_pd.const
execute if score #las_mod djzc444_pd.calc matches 0 run particle minecraft:end_rod ~ ~ ~ 0.03 0.03 0.03 0.005 1 force

# 方块阻挡检测（与解放者一致使用 #djzc444_pd:ray_pass）
execute unless block ~ ~ ~ #djzc444_pd:ray_pass run return run particle minecraft:flame ~ ~ ~ 0.12 0.12 0.12 0.04 4 force

# 实体包围盒命中检测（dx/dy/dz=1.2 提高移动目标命中率）
execute positioned ~-0.6 ~-0.6 ~-0.6 as @e[dx=1.2,dy=1.2,dz=1.2,tag=!pd_las_shooter,tag=!pd_sentry_part,type=!#djzc444_pd:ray_ignore] unless entity @s[type=player,gamemode=spectator] run tag @s add pd_las_hit
execute if entity @e[tag=pd_las_hit,distance=..4] run return run function djzc444_pd:weapon/laser_hit

execute if score #las_dist djzc444_pd.calc matches 200.. run return 1
execute positioned ^ ^ ^1 run function djzc444_pd:weapon/laser_ray
