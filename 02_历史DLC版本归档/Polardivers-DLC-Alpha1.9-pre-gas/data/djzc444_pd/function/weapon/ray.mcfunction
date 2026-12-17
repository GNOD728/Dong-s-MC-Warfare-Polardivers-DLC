# AR-23 解放者射线步进：支持敌方阵营玩家、无阵营怪物/测试靶子、敌方哨戒，排除队友、旁观者与非活体。
execute unless block ~ ~ ~ #djzc444_pd:ray_pass run return run particle minecraft:crit ~ ~ ~ 0.1 0.1 0.1 0.05 4 force

# 可视金色弹道粒子
execute if score #steps djzc444_pd.lib_cd matches ..118 run particle minecraft:dust{color:[1.0,0.85,0.15],scale:0.45} ~ ~ ~ 0 0 0 0 1 force

# 阵营判定：注意不能在 @e 里直接写 gamemode=!spectator（会排除所有非玩家生物），改用 unless entity @s[type=player,gamemode=spectator]
execute if entity @s[team=CT] positioned ~-0.35 ~-0.35 ~-0.35 as @e[dx=0.7,dy=0.7,dz=0.7,tag=!pd_shooter,tag=!pd_sentry_part,tag=!pd_sentry_ct,team=!CT,type=!#djzc444_pd:ray_ignore] unless entity @s[type=player,gamemode=spectator] run tag @s add pd_ray_hit
execute if entity @s[team=T] positioned ~-0.35 ~-0.35 ~-0.35 as @e[dx=0.7,dy=0.7,dz=0.7,tag=!pd_shooter,tag=!pd_sentry_part,tag=!pd_sentry_t,team=!T,type=!#djzc444_pd:ray_ignore] unless entity @s[type=player,gamemode=spectator] run tag @s add pd_ray_hit
execute if entity @s[team=] positioned ~-0.35 ~-0.35 ~-0.35 as @e[dx=0.7,dy=0.7,dz=0.7,tag=!pd_shooter,tag=!pd_sentry_part,type=!#djzc444_pd:ray_ignore] unless entity @s[type=player,gamemode=spectator] run tag @s add pd_ray_hit

execute if entity @e[tag=pd_ray_hit,distance=..4] run return run function djzc444_pd:weapon/hit

scoreboard players remove #steps djzc444_pd.lib_cd 1
execute if score #steps djzc444_pd.lib_cd matches 1.. positioned ^ ^ ^0.5 run function djzc444_pd:weapon/ray
