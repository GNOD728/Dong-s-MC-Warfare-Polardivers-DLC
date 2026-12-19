# 宏函数：APHET 穿甲高爆直击（距弹头 2.2 格内最近目标：基础 23 穿盾伤，重甲单位额外 +5 = 28 穿盾伤）。
tag @e[tag=pd_ac_hit] remove pd_ac_hit
execute positioned ~ ~-0.9 ~ run tag @e[type=!#djzc444_pd:ray_ignore,distance=..2.2,sort=nearest,limit=1] add pd_ac_hit
execute as @e[tag=pd_ac_hit,limit=1] if entity @s[type=player,gamemode=spectator] run tag @s remove pd_ac_hit
execute as @e[tag=pd_ac_hit,limit=1] run function djzc444_pd:stratagem/api/check_heavy

$execute if entity @a[scores={djzc444_pd.uid=$(owner)}] as @e[tag=pd_ac_hit,limit=1,tag=pd_is_heavy] run damage @s 28 minecraft:indirect_magic by @a[scores={djzc444_pd.uid=$(owner)},limit=1]
$execute if entity @a[scores={djzc444_pd.uid=$(owner)}] as @e[tag=pd_ac_hit,limit=1,tag=!pd_is_heavy] run damage @s 23 minecraft:indirect_magic by @a[scores={djzc444_pd.uid=$(owner)},limit=1]
$execute unless entity @a[scores={djzc444_pd.uid=$(owner)}] as @e[tag=pd_ac_hit,limit=1,tag=pd_is_heavy] run damage @s 28 minecraft:indirect_magic
$execute unless entity @a[scores={djzc444_pd.uid=$(owner)}] as @e[tag=pd_ac_hit,limit=1,tag=!pd_is_heavy] run damage @s 23 minecraft:indirect_magic
execute as @e[tag=pd_ac_hit,limit=1,tag=pd_is_heavy] run function djzc444_pd:advancement/check_heavy_kill
$execute if entity @e[tag=pd_ac_hit,tag=pd_bb_killed] run advancement grant @a[scores={djzc444_pd.uid=$(owner)},limit=1] only djzc444_pd:polardivers/bunker_buster
tag @e[tag=pd_ac_hit] remove pd_bb_killed

execute if entity @e[tag=pd_ac_hit,tag=pd_is_heavy] run playsound minecraft:entity.item.break master @a[distance=..32] ~ ~ ~ 0.8 0.9
tag @e[tag=pd_ac_hit] remove pd_is_heavy
tag @e[tag=pd_ac_hit] remove pd_ac_hit
