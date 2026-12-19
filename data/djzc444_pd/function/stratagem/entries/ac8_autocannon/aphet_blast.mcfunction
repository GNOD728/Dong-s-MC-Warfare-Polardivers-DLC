# 宏函数：APHET 紧凑高爆（半径 2.5 格，25 点爆炸伤，友伤与自伤全部开启）。
$execute if entity @a[scores={djzc444_pd.uid=$(owner)},team=CT] as @e[type=!#djzc444_pd:ray_ignore,team=!CT,distance=..2.5] unless entity @s[type=player,gamemode=spectator] run damage @s 25 minecraft:explosion by @a[scores={djzc444_pd.uid=$(owner)},limit=1]
$execute if entity @a[scores={djzc444_pd.uid=$(owner)},team=CT] as @e[type=!#djzc444_pd:ray_ignore,team=CT,distance=..2.5] unless entity @s[type=player,gamemode=spectator] run damage @s 25 minecraft:explosion
$execute if entity @a[scores={djzc444_pd.uid=$(owner)},team=T] as @e[type=!#djzc444_pd:ray_ignore,team=!T,distance=..2.5] unless entity @s[type=player,gamemode=spectator] run damage @s 25 minecraft:explosion by @a[scores={djzc444_pd.uid=$(owner)},limit=1]
$execute if entity @a[scores={djzc444_pd.uid=$(owner)},team=T] as @e[type=!#djzc444_pd:ray_ignore,team=T,distance=..2.5] unless entity @s[type=player,gamemode=spectator] run damage @s 25 minecraft:explosion
$execute if entity @a[scores={djzc444_pd.uid=$(owner)},team=] as @e[type=!#djzc444_pd:ray_ignore,distance=..2.5] unless entity @s[type=player,gamemode=spectator] unless entity @s[scores={djzc444_pd.uid=$(owner)}] run damage @s 25 minecraft:explosion by @a[scores={djzc444_pd.uid=$(owner)},limit=1]
$execute if entity @a[scores={djzc444_pd.uid=$(owner)},team=] as @a[scores={djzc444_pd.uid=$(owner)},gamemode=!spectator,distance=..2.5] run damage @s 25 minecraft:explosion
$execute unless entity @a[scores={djzc444_pd.uid=$(owner)}] as @e[type=!#djzc444_pd:ray_ignore,distance=..2.5] unless entity @s[type=player,gamemode=spectator] run damage @s 25 minecraft:explosion
$execute as @a[scores={djzc444_pd.uid=$(owner)},limit=1] run function djzc444_pd:advancement/check_ff
