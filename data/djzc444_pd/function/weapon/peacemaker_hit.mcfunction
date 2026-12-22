damage @e[tag=pd_peace_hit,distance=..4,sort=nearest,limit=1] 10 minecraft:player_attack by @a[tag=pd_peace_shooter,limit=1]
execute at @e[tag=pd_peace_hit,distance=..4,sort=nearest,limit=1] run particle minecraft:crit ~ ~1 ~ 0.2 0.3 0.2 0.1 6 force
tag @e[tag=pd_peace_hit,distance=..4] remove pd_peace_hit
