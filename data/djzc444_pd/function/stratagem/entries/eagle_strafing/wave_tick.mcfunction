# 飞鹰扫射每 tick 推进：每 2 tick 前进 2.6 格，共 10 波（总长 26 格）
execute if score @s djzc444_pd.life matches 1.. run return run scoreboard players remove @s djzc444_pd.life 1

scoreboard players set @s djzc444_pd.life 1
execute at @s run tp @s ^ ^ ^2.6
execute at @s run particle minecraft:explosion ~ ~0.6 ~ 0.6 0.4 0.6 0 2 force
execute at @s run particle minecraft:flame ~ ~0.8 ~ 0.9 0.6 0.9 0.08 16 force
execute at @s run particle minecraft:crit ~ ~1.2 ~ 0.8 0.8 0.8 0.15 12 force
execute at @s run playsound minecraft:entity.generic.explode master @a[distance=..56] ~ ~ ~ 0.8 1.3

data modify storage djzc444_pd:stratagem combat set value {owner:0}
execute store result storage djzc444_pd:stratagem combat.owner int 1 run scoreboard players get @s djzc444_pd.owner
execute at @s run function djzc444_pd:stratagem/entries/eagle_strafing/blast with storage djzc444_pd:stratagem combat

scoreboard players remove @s djzc444_pd.fuse 1
execute if score @s djzc444_pd.fuse matches ..0 run kill @s
