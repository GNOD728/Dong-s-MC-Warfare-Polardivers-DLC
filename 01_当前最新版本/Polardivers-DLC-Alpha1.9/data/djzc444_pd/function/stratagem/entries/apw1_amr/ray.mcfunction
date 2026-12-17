# APW-1 400 格反器材射线（1.0 格/步，无火焰，超音速青白气浪轨迹）
execute unless block ~ ~ ~ #djzc444_pd:ray_pass run return run particle minecraft:crit ~ ~ ~ 0.15 0.15 0.15 0.08 8 force

# 每步清淡青白弹道，无任何火焰
execute if score #steps djzc444_pd.amr_cd matches ..398 run particle minecraft:dust{color:[0.65,0.92,1.0],scale:0.45} ~ ~ ~ 0 0 0 0 1 force

# 阵营判定（同样避开 @e[gamemode=!spectator] 陷阱，支持敌方玩家、无阵营怪物与敌方哨戒）
execute if entity @s[team=CT] positioned ~-0.4 ~-0.4 ~-0.4 as @e[dx=0.8,dy=0.8,dz=0.8,tag=!pd_shooter,tag=!pd_sentry_part,tag=!pd_sentry_ct,team=!CT,type=!#djzc444_pd:ray_ignore] unless entity @s[type=player,gamemode=spectator] run tag @s add pd_amr_hit
execute if entity @s[team=T] positioned ~-0.4 ~-0.4 ~-0.4 as @e[dx=0.8,dy=0.8,dz=0.8,tag=!pd_shooter,tag=!pd_sentry_part,tag=!pd_sentry_t,team=!T,type=!#djzc444_pd:ray_ignore] unless entity @s[type=player,gamemode=spectator] run tag @s add pd_amr_hit
execute if entity @s[team=] positioned ~-0.4 ~-0.4 ~-0.4 as @e[dx=0.8,dy=0.8,dz=0.8,tag=!pd_shooter,tag=!pd_sentry_part,type=!#djzc444_pd:ray_ignore] unless entity @s[type=player,gamemode=spectator] run tag @s add pd_amr_hit

execute if entity @e[tag=pd_amr_hit,distance=..4] run return run function djzc444_pd:stratagem/entries/apw1_amr/hit

scoreboard players remove #steps djzc444_pd.amr_cd 1
execute if score #steps djzc444_pd.amr_cd matches 1.. positioned ^ ^ ^1.0 run function djzc444_pd:stratagem/entries/apw1_amr/ray
