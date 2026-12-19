# 宏函数：鹈鹕二号高爆直击（纯 minecraft:explosion 爆炸伤害：基础 23，重甲单位 +5 = 28，绝不使用魔法伤害）
tag @e[tag=pd_ac_hit] remove pd_ac_hit
execute positioned ~ ~-0.9 ~ run tag @e[type=!#djzc444_pd:ray_ignore,distance=..2.2,sort=nearest,limit=1] add pd_ac_hit
execute as @e[tag=pd_ac_hit,limit=1] if entity @s[type=player,gamemode=spectator] run tag @s remove pd_ac_hit
execute as @e[tag=pd_ac_hit,limit=1] run function djzc444_pd:stratagem/api/check_heavy

$execute if entity @a[scores={djzc444_pd.uid=$(owner)}] as @e[tag=pd_ac_hit,limit=1,tag=pd_is_heavy] run damage @s 28 minecraft:explosion by @a[scores={djzc444_pd.uid=$(owner)},limit=1]
$execute if entity @a[scores={djzc444_pd.uid=$(owner)}] as @e[tag=pd_ac_hit,limit=1,tag=!pd_is_heavy] run damage @s 23 minecraft:explosion by @a[scores={djzc444_pd.uid=$(owner)},limit=1]
$execute unless entity @a[scores={djzc444_pd.uid=$(owner)}] as @e[tag=pd_ac_hit,limit=1,tag=pd_is_heavy] run damage @s 28 minecraft:explosion
$execute unless entity @a[scores={djzc444_pd.uid=$(owner)}] as @e[tag=pd_ac_hit,limit=1,tag=!pd_is_heavy] run damage @s 23 minecraft:explosion

execute if entity @e[tag=pd_ac_hit,tag=pd_is_heavy] run playsound minecraft:entity.item.break master @a[distance=..32] ~ ~ ~ 0.8 0.9
tag @e[tag=pd_ac_hit] remove pd_is_heavy
tag @e[tag=pd_ac_hit] remove pd_ac_hit
