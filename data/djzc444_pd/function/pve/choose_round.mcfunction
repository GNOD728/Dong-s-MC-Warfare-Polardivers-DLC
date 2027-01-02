execute if entity @s[tag=pd_pve_sanlian] unless entity @e[tag=pd_pve_mob,distance=..8] run tag @s add pd_pve_explosive
execute if entity @s[tag=pd_bot_rocket] unless entity @e[tag=pd_pve_mob,distance=..8] run tag @s add pd_pve_explosive
execute if entity @s[tag=pd_bot_giant] positioned as @s positioned ~ ~8.5 ~ run function djzc444_pd:pve/shoot
execute unless entity @s[tag=pd_bot_giant] positioned as @s run function djzc444_pd:pve/shoot
tag @s remove pd_pve_explosive
