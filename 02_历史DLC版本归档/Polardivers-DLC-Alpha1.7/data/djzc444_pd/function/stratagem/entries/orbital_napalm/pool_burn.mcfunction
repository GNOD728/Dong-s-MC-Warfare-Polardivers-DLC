# 宏函数：虚拟凝固汽油火海持续灼烧伤害 12（半径 7 格，每 0.5 秒结算，不分敌我）。
$execute if entity @a[scores={djzc444_pd.uid=$(owner)}] as @e[type=!#djzc444_pd:ray_ignore,distance=..7] unless entity @s[type=player,gamemode=spectator] run damage @s 12 minecraft:on_fire by @a[scores={djzc444_pd.uid=$(owner)},limit=1]
$execute unless entity @a[scores={djzc444_pd.uid=$(owner)}] as @e[type=!#djzc444_pd:ray_ignore,distance=..7] unless entity @s[type=player,gamemode=spectator] run damage @s 12 minecraft:on_fire
