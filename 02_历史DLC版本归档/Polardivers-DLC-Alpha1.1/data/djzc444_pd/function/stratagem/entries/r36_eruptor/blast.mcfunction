# 宏函数：R-36 爆裂铳母弹中心范围伤害 28（距爆心 4 格内）。
# 注意：/damage 只接受单个目标实体，必须通过 execute as @e[...] run damage @s 逐个结算。
$execute if entity @a[scores={djzc444_pd.uid=$(owner)}] as @e[type=!#djzc444_pd:ray_ignore,distance=..4] unless entity @s[type=player,gamemode=spectator] run damage @s 28 minecraft:explosion by @a[scores={djzc444_pd.uid=$(owner)},limit=1]
$execute unless entity @a[scores={djzc444_pd.uid=$(owner)}] as @e[type=!#djzc444_pd:ray_ignore,distance=..4] unless entity @s[type=player,gamemode=spectator] run damage @s 28 minecraft:explosion
