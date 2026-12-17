# 宏函数：矛枪落点直击破甲追加（配合弩箭自身约 10 伤，常规合计 ~35 穿盾伤 / 重甲合计 ~50 穿盾伤）+ 1.5s 缓慢 IV 硬直。
tag @e[tag=pd_spear_hit] remove pd_spear_hit
execute positioned ~ ~-0.9 ~ run tag @e[type=!#djzc444_pd:ray_ignore,distance=..2.0,sort=nearest,limit=1] add pd_spear_hit
execute as @e[tag=pd_spear_hit,limit=1] if entity @s[type=player,gamemode=spectator] run tag @s remove pd_spear_hit
execute as @e[tag=pd_spear_hit,limit=1] run function djzc444_pd:stratagem/api/check_heavy

effect give @e[tag=pd_spear_hit,limit=1] minecraft:slowness 2 3 true
$execute if entity @a[scores={djzc444_pd.uid=$(owner)}] as @e[tag=pd_spear_hit,limit=1,tag=pd_is_heavy] run damage @s 40 minecraft:indirect_magic by @a[scores={djzc444_pd.uid=$(owner)},limit=1]
$execute if entity @a[scores={djzc444_pd.uid=$(owner)}] as @e[tag=pd_spear_hit,limit=1,tag=!pd_is_heavy] run damage @s 25 minecraft:indirect_magic by @a[scores={djzc444_pd.uid=$(owner)},limit=1]
$execute unless entity @a[scores={djzc444_pd.uid=$(owner)}] as @e[tag=pd_spear_hit,limit=1,tag=pd_is_heavy] run damage @s 40 minecraft:indirect_magic
$execute unless entity @a[scores={djzc444_pd.uid=$(owner)}] as @e[tag=pd_spear_hit,limit=1,tag=!pd_is_heavy] run damage @s 25 minecraft:indirect_magic

execute if entity @e[tag=pd_spear_hit,tag=pd_is_heavy] run playsound minecraft:entity.item.break master @a[distance=..32] ~ ~ ~ 0.8 0.9
tag @e[tag=pd_spear_hit] remove pd_is_heavy
tag @e[tag=pd_spear_hit] remove pd_spear_hit
