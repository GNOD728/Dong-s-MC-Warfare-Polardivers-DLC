# 宏函数：单发轨道凝固汽油弹触地爆炸伤害 40（半径 5 格，不分敌我）。
$execute if entity @a[scores={djzc444_pd.uid=$(owner)}] as @e[type=!#djzc444_pd:ray_ignore,distance=..5] unless entity @s[type=player,gamemode=spectator] run damage @s 40 minecraft:explosion by @a[scores={djzc444_pd.uid=$(owner)},limit=1]
$execute unless entity @a[scores={djzc444_pd.uid=$(owner)}] as @e[type=!#djzc444_pd:ray_ignore,distance=..5] unless entity @s[type=player,gamemode=spectator] run damage @s 40 minecraft:explosion
