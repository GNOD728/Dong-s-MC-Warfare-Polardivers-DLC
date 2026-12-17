# 两个相交的选择框将检测范围收窄到射线采样点。
execute unless block ~ ~ ~ #djzc444_pd:ray_pass run return 0
execute if entity @s[team=CT] positioned ~-1 ~-1 ~-1 as @e[team=T,dx=0,dy=0,dz=0] positioned ~1 ~1 ~1 if entity @s[dx=0,dy=0,dz=0] unless entity @s[type=player,gamemode=spectator] run tag @s add pd_ray_hit
execute if entity @s[team=T] positioned ~-1 ~-1 ~-1 as @e[team=CT,dx=0,dy=0,dz=0] positioned ~1 ~1 ~1 if entity @s[dx=0,dy=0,dz=0] unless entity @s[type=player,gamemode=spectator] run tag @s add pd_ray_hit
execute if entity @e[tag=pd_ray_hit,distance=..16] run return run function djzc444_pd:weapon/hit
scoreboard players remove #steps djzc444_pd.lib_cd 1
execute if score #steps djzc444_pd.lib_cd matches 0.. positioned ^ ^ ^0.25 run function djzc444_pd:weapon/ray
