# 宏函数：飞鹰爆炸伤害 54。
# 参数：owner（投掷者 uid）
# 以落点为中心向下 1 格、水平 ±5 格取 10×10×4 的判定盒，不分敌我。
# 注意：/damage 只接受单个目标实体，必须通过 execute as @e[...] run damage @s 逐个结算。
$execute positioned ~-5 ~-1 ~-5 if entity @a[scores={djzc444_pd.uid=$(owner)}] as @e[type=!#djzc444_pd:ray_ignore,dx=10,dy=4,dz=10] unless entity @s[type=player,gamemode=spectator] run damage @s 54 minecraft:explosion by @a[scores={djzc444_pd.uid=$(owner)},limit=1]
$execute positioned ~-5 ~-1 ~-5 unless entity @a[scores={djzc444_pd.uid=$(owner)}] as @e[type=!#djzc444_pd:ray_ignore,dx=10,dy=4,dz=10] unless entity @s[type=player,gamemode=spectator] run damage @s 54 minecraft:explosion
