# 120mm 炮弹单步推进（1.8 格），检测实心方块或 3D 实体命中（排除本车）
execute at @s run tp @s ^ ^ ^1.8
execute at @s run particle minecraft:dust{color:[1.0,0.68,0.12],scale:1.5} ~ ~ ~ 0.08 0.08 0.08 0 3 force
execute at @s run particle minecraft:smoke ~ ~ ~ 0.06 0.06 0.06 0.01 2 force

# 撞到实心方块 → 引爆
execute at @s unless block ~ ~ ~ #djzc444_pd:ray_pass run scoreboard players set #sh_hit djzc444_pd.calc 1
execute if score #sh_hit djzc444_pd.calc matches 1 at @s run return run function djzc444_pd:stratagem/entries/tank_bastion/shell_hit

# 命中任意实体（3D 身体盒，排除发射本车自身/中继箱/炮手座与车内乘员）
execute at @s positioned ~-0.85 ~-1.6 ~-0.85 as @e[dx=1.7,dy=2.1,dz=1.7,type=!#djzc444_pd:ray_ignore,tag=!pd_bastion_gseat] unless entity @s[type=player,gamemode=spectator] unless score @s djzc444_pd.mech_id = #sh_mid djzc444_pd.mech_id run scoreboard players set #sh_hit djzc444_pd.calc 1
execute if score #sh_hit djzc444_pd.calc matches 1 at @s run return run function djzc444_pd:stratagem/entries/tank_bastion/shell_hit
