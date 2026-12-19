# 鹈鹕二号纯高爆机炮弹丸子步进（ac_mode = 2：每步前进 1 格，碰方块或 1.1 格内敌方实体即引爆纯爆炸伤害）
execute at @s run tp @s ^ ^ ^1
execute at @s unless block ~ ~ ~ #djzc444_pd:ray_pass run return run function djzc444_pd:stratagem/entries/ac8_autocannon/impact_pelican
execute at @s positioned ~ ~-0.8 ~ if entity @e[type=!#djzc444_pd:ray_ignore,distance=..1.1] run return run function djzc444_pd:stratagem/entries/ac8_autocannon/impact_pelican
execute at @s run particle minecraft:flame ~ ~ ~ 0.05 0.05 0.05 0.01 2 force
execute at @s run particle minecraft:smoke ~ ~ ~ 0.06 0.06 0.06 0.01 1 force
