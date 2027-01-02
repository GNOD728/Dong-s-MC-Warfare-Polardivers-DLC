execute unless score #running djzc444_pd.pve matches 1 run return 0
execute unless entity @e[tag=pd_pve_center,type=marker] run return 0
execute if entity @e[tag=pd_pve_center,type=marker,distance=..16] run return 0
execute facing entity @e[type=marker,tag=pd_pve_center,sort=nearest,limit=1] feet rotated ~ 0 positioned ^ ^ ^0.145 if loaded ~ ~ ~ if block ~ ~ ~ air if block ~ ~1 ~ air run tp @s ~ ~ ~ ~ 0
