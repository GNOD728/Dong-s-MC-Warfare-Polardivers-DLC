# 同轴重机枪射线步进（每步 1.5 格，最大 64 步 = 96 格射程）
scoreboard players remove #b_mg_step djzc444_pd.calc 1
execute if score #b_mg_step djzc444_pd.calc matches ..-1 run return 0
execute unless block ~ ~ ~ #djzc444_pd:ray_pass run particle minecraft:crit ~ ~ ~ 0.1 0.1 0.1 0.05 4 force
execute unless block ~ ~ ~ #djzc444_pd:ray_pass run return 0

particle minecraft:dust{color:[1.0,0.9,0.3],scale:0.65} ~ ~ ~ 0 0 0 0 1 force

# 检测 3D 命中（排除本车自身/中继受击箱/炮手座与车内乘员）
execute positioned ~-0.45 ~-0.45 ~-0.45 as @e[dx=0.9,dy=0.9,dz=0.9,type=!#djzc444_pd:ray_ignore,tag=!pd_b_mg_shooter,tag=!pd_bastion_crew_cur,tag=!pd_bastion_gseat] unless entity @s[type=player,gamemode=spectator] unless score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id run tag @s add pd_b_mg_hit
execute if entity @e[tag=pd_b_mg_hit] run return run function djzc444_pd:stratagem/entries/tank_bastion/mg_hit

execute positioned ^ ^ ^1.5 run function djzc444_pd:stratagem/entries/tank_bastion/mg_ray
