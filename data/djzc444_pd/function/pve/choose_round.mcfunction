execute if entity @s[tag=pd_pve_sanlian] unless entity @e[tag=pd_pve_mob,distance=..8] run tag @s add pd_pve_explosive
execute positioned as @s run function djzc444_pd:pve/shoot
tag @s remove pd_pve_explosive
