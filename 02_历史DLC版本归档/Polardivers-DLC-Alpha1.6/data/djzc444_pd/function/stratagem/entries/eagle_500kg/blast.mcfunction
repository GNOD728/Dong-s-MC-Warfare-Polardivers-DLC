# 宏函数：飞鹰500kg爆炸伤害 80。
# 参数：owner（投掷者 uid）
# 以落点为中心向下 1 格、水平 ±5 格取 10×10×4 的判定盒，不分敌我。
$execute positioned ~-5 ~-1 ~-5 if entity @a[scores={djzc444_pd.uid=$(owner)}] as @e[type=!#djzc444_pd:ray_ignore,dx=10,dy=4,dz=10] unless entity @s[type=player,gamemode=spectator] run damage @s 80 minecraft:explosion by @a[scores={djzc444_pd.uid=$(owner)},limit=1]
$execute positioned ~-5 ~-1 ~-5 unless entity @a[scores={djzc444_pd.uid=$(owner)}] as @e[type=!#djzc444_pd:ray_ignore,dx=10,dy=4,dz=10] unless entity @s[type=player,gamemode=spectator] run damage @s 80 minecraft:explosion
