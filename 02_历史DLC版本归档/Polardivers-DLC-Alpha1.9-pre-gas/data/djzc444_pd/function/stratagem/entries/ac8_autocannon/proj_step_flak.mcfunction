# 高射空爆子步：飞过安全保险（life<=28）后，进入任意非旁观实体躯干中心 3.5 格内立刻半空近炸！
tp @s ^ ^ ^1.0
execute at @s run particle minecraft:crit ~ ~ ~ 0.04 0.04 0.04 0.01 1 force
execute at @s run particle minecraft:smoke ~ ~ ~ 0.04 0.04 0.04 0.01 1 force
execute at @s unless block ~ ~ ~ #djzc444_pd:ray_pass run return run function djzc444_pd:stratagem/entries/ac8_autocannon/impact_flak
execute at @s positioned ~ ~-0.9 ~ if score @s djzc444_pd.life matches ..28 if entity @e[type=!#djzc444_pd:ray_ignore,distance=..3.5] run return run function djzc444_pd:stratagem/entries/ac8_autocannon/impact_flak
