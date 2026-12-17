damage @e[tag=pd_ray_hit,distance=..4,sort=nearest,limit=1] 14 minecraft:arrow by @s
execute at @e[tag=pd_ray_hit,distance=..4,sort=nearest,limit=1] run particle minecraft:crit ~ ~1 ~ 0.25 0.35 0.25 0.1 8 force
playsound minecraft:entity.arrow.hit_player player @s ~ ~ ~ 0.6 1.2
tag @e[tag=pd_ray_hit,distance=..4] remove pd_ray_hit
