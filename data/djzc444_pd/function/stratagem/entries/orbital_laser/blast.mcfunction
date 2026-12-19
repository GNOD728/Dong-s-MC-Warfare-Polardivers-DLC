# 宏函数：轨道激光 15 点/脉冲（4次/秒 = 60/s，重甲额外 +5/脉冲 = +20/s 即 80/s）+ 附加点燃（pd_laser_burn 5s，6伤/s）
tag @e[tag=pd_ol_hit] remove pd_ol_hit
tag @e[type=!#djzc444_pd:ray_ignore,distance=..2.4] add pd_ol_hit
execute as @e[tag=pd_ol_hit] if entity @s[type=player,gamemode=spectator] run tag @s remove pd_ol_hit
execute as @e[tag=pd_ol_hit] run function djzc444_pd:stratagem/api/check_heavy

$execute if entity @a[scores={djzc444_pd.uid=$(owner)}] as @e[tag=pd_ol_hit,tag=pd_is_heavy] run damage @s 20 minecraft:indirect_magic by @a[scores={djzc444_pd.uid=$(owner)},limit=1]
$execute if entity @a[scores={djzc444_pd.uid=$(owner)}] as @e[tag=pd_ol_hit,tag=!pd_is_heavy] run damage @s 15 minecraft:indirect_magic by @a[scores={djzc444_pd.uid=$(owner)},limit=1]
$execute unless entity @a[scores={djzc444_pd.uid=$(owner)}] as @e[tag=pd_ol_hit,tag=pd_is_heavy] run damage @s 20 minecraft:indirect_magic
$execute unless entity @a[scores={djzc444_pd.uid=$(owner)}] as @e[tag=pd_ol_hit,tag=!pd_is_heavy] run damage @s 15 minecraft:indirect_magic

execute as @e[tag=pd_ol_hit] run scoreboard players set @s djzc444_pd.burn 5
execute as @e[tag=pd_ol_hit] run data modify entity @s Fire set value 100s
tag @e[tag=pd_ol_hit] remove pd_is_heavy
tag @e[tag=pd_ol_hit] remove pd_ol_hit
