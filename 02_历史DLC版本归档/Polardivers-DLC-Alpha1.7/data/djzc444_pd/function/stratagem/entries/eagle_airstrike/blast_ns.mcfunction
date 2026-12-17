# 宏函数：飞鹰空袭南北横扫（X=12, Z=20, Y=6），伤害 45 不分敌我。
$execute positioned ~-6 ~-1 ~-10 if entity @a[scores={djzc444_pd.uid=$(owner)}] as @e[type=!#djzc444_pd:ray_ignore,dx=12,dy=6,dz=20] unless entity @s[type=player,gamemode=spectator] run damage @s 45 minecraft:explosion by @a[scores={djzc444_pd.uid=$(owner)},limit=1]
$execute positioned ~-6 ~-1 ~-10 unless entity @a[scores={djzc444_pd.uid=$(owner)}] as @e[type=!#djzc444_pd:ray_ignore,dx=12,dy=6,dz=20] unless entity @s[type=player,gamemode=spectator] run damage @s 45 minecraft:explosion
