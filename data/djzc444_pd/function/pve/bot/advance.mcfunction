execute unless entity @e[type=marker,tag=pd_pve_center] run return 0
execute if entity @e[type=marker,tag=pd_pve_center,distance=..3] run return 0
execute if entity @s[tag=pd_kick] run return 0
execute facing entity @e[type=marker,tag=pd_pve_center,sort=nearest,limit=1] feet rotated ~ 0 positioned ^ ^ ^0.072 if loaded ~ ~ ~ run function djzc444_pd:pve/bot/step
