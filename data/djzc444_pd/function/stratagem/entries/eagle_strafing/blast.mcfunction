# 宏函数：飞鹰扫射单波 25 点爆炸伤（重甲额外 +10 = 35），半径 2.4 格，友伤/自伤开启
tag @e[tag=pd_es_hit] remove pd_es_hit
tag @e[type=!#djzc444_pd:ray_ignore,distance=..2.4] add pd_es_hit
execute as @e[tag=pd_es_hit] if entity @s[type=player,gamemode=spectator] run tag @s remove pd_es_hit
execute as @e[tag=pd_es_hit] run function djzc444_pd:stratagem/api/check_heavy

$execute if entity @a[scores={djzc444_pd.uid=$(owner)}] as @e[tag=pd_es_hit,tag=pd_is_heavy] run damage @s 35 minecraft:explosion by @a[scores={djzc444_pd.uid=$(owner)},limit=1]
$execute if entity @a[scores={djzc444_pd.uid=$(owner)}] as @e[tag=pd_es_hit,tag=!pd_is_heavy] run damage @s 25 minecraft:explosion by @a[scores={djzc444_pd.uid=$(owner)},limit=1]
$execute unless entity @a[scores={djzc444_pd.uid=$(owner)}] as @e[tag=pd_es_hit,tag=pd_is_heavy] run damage @s 35 minecraft:explosion
$execute unless entity @a[scores={djzc444_pd.uid=$(owner)}] as @e[tag=pd_es_hit,tag=!pd_is_heavy] run damage @s 25 minecraft:explosion

tag @e[tag=pd_es_hit] remove pd_is_heavy
tag @e[tag=pd_es_hit] remove pd_es_hit
