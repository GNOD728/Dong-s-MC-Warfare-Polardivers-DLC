# 宏函数：R-36 爆裂铳母弹中心范围伤害 60（距爆心 4 格内，敌我、友军误伤与自伤全部生效）。
$execute if entity @a[scores={djzc444_pd.uid=$(owner)},team=CT] as @e[type=!#djzc444_pd:ray_ignore,team=!CT,distance=..4] unless entity @s[type=player,gamemode=spectator] run damage @s 60 minecraft:explosion by @a[scores={djzc444_pd.uid=$(owner)},limit=1]
$execute if entity @a[scores={djzc444_pd.uid=$(owner)},team=CT] as @e[type=!#djzc444_pd:ray_ignore,team=CT,distance=..4] unless entity @s[type=player,gamemode=spectator] run damage @s 60 minecraft:explosion
$execute if entity @a[scores={djzc444_pd.uid=$(owner)},team=T] as @e[type=!#djzc444_pd:ray_ignore,team=!T,distance=..4] unless entity @s[type=player,gamemode=spectator] run damage @s 60 minecraft:explosion by @a[scores={djzc444_pd.uid=$(owner)},limit=1]
$execute if entity @a[scores={djzc444_pd.uid=$(owner)},team=T] as @e[type=!#djzc444_pd:ray_ignore,team=T,distance=..4] unless entity @s[type=player,gamemode=spectator] run damage @s 60 minecraft:explosion
$execute if entity @a[scores={djzc444_pd.uid=$(owner)},team=] as @e[type=!#djzc444_pd:ray_ignore,distance=..4] unless entity @s[type=player,gamemode=spectator] unless entity @s[scores={djzc444_pd.uid=$(owner)}] run damage @s 60 minecraft:explosion by @a[scores={djzc444_pd.uid=$(owner)},limit=1]
$execute if entity @a[scores={djzc444_pd.uid=$(owner)},team=] as @a[scores={djzc444_pd.uid=$(owner)},gamemode=!spectator,distance=..4] run damage @s 60 minecraft:explosion
$execute unless entity @a[scores={djzc444_pd.uid=$(owner)}] as @e[type=!#djzc444_pd:ray_ignore,distance=..4] unless entity @s[type=player,gamemode=spectator] run damage @s 60 minecraft:explosion
$execute as @a[scores={djzc444_pd.uid=$(owner)},limit=1] run function djzc444_pd:advancement/check_ff
