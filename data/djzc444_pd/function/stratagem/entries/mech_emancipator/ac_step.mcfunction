tp @s ^ ^ ^1.0
execute at @s run particle minecraft:flame ~ ~ ~ 0.04 0.04 0.04 0.01 2 force
execute at @s run particle minecraft:crit ~ ~ ~ 0.03 0.03 0.03 0.01 1 force
execute at @s unless block ~ ~ ~ #djzc444_pd:ray_pass run return run function djzc444_pd:stratagem/entries/mech_emancipator/ac_impact
execute at @s if entity @e[type=!#djzc444_pd:ray_ignore,tag=!pd_mech,tag=!pd_mech_hb,distance=..1.4] run return run function djzc444_pd:stratagem/entries/mech_emancipator/ac_impact
