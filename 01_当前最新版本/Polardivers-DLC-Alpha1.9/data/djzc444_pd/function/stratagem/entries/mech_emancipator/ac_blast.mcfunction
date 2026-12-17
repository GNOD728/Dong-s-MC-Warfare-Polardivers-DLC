# 宏函数：机炮烟花弹 30 点爆炸伤害（半径 3 格，排除旁观者）。
$execute if entity @a[scores={djzc444_pd.uid=$(owner)}] as @e[type=!#djzc444_pd:ray_ignore,distance=..3] unless entity @s[type=player,gamemode=spectator] run damage @s 30 minecraft:explosion by @a[scores={djzc444_pd.uid=$(owner)},limit=1]
$execute unless entity @a[scores={djzc444_pd.uid=$(owner)}] as @e[type=!#djzc444_pd:ray_ignore,distance=..3] unless entity @s[type=player,gamemode=spectator] run damage @s 30 minecraft:explosion
