# 火柱步进（每步 1.0 格，遇实体方块停止，对沿线 1.8 格内造成 7 点火焰伤；5次/秒 = 35/s）
execute at @s run tp @s ^ ^ ^1.0
execute at @s unless block ~ ~ ~ #djzc444_pd:ray_pass run return 0
execute at @s run particle minecraft:flame ~ ~ ~ 0.25 0.25 0.25 0.03 5 force
execute at @s run particle minecraft:smoke ~ ~ ~ 0.2 0.2 0.2 0.01 1 force
execute at @s as @e[type=!#djzc444_pd:ray_ignore,tag=!pd_flame_sentry,distance=..1.8] unless entity @s[type=player,gamemode=spectator] run damage @s 7 minecraft:in_fire
execute at @s as @e[type=!#djzc444_pd:ray_ignore,tag=!pd_flame_sentry,distance=..1.8] unless entity @s[type=player,gamemode=spectator] run data modify entity @s Fire set value 60s
scoreboard players remove @s djzc444_pd.life 1
execute if score @s djzc444_pd.life matches 1.. at @s run function djzc444_pd:stratagem/entries/sentry_flame/jet_step
