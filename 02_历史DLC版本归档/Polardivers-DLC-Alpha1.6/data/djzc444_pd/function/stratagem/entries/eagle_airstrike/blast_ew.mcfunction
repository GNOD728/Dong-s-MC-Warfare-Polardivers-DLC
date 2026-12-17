# 宏函数：飞鹰空袭东西横扫（X=20, Z=12, Y=6），伤害 45 不分敌我。
$execute positioned ~-10 ~-1 ~-6 if entity @a[scores={djzc444_pd.uid=$(owner)}] as @e[type=!#djzc444_pd:ray_ignore,dx=20,dy=6,dz=12] unless entity @s[type=player,gamemode=spectator] run damage @s 45 minecraft:explosion by @a[scores={djzc444_pd.uid=$(owner)},limit=1]
$execute positioned ~-10 ~-1 ~-6 unless entity @a[scores={djzc444_pd.uid=$(owner)}] as @e[type=!#djzc444_pd:ray_ignore,dx=20,dy=6,dz=12] unless entity @s[type=player,gamemode=spectator] run damage @s 45 minecraft:explosion
