tag @s add pd_fb_shooter
execute as @e[tag=pd_ray_hit,distance=..4,sort=nearest,limit=1] at @s run function djzc444_pd:weapon/hit_feedback_pre
damage @e[tag=pd_ray_hit,distance=..4,sort=nearest,limit=1] 14 djzc444_pd:bullet by @s
execute as @e[tag=pd_ray_hit,distance=..4,sort=nearest,limit=1] at @s run function djzc444_pd:weapon/hit_feedback_post
execute at @e[tag=pd_ray_hit,distance=..4,sort=nearest,limit=1] run particle minecraft:crit ~ ~1 ~ 0.25 0.35 0.25 0.1 8 force
tag @e[tag=pd_ray_hit,distance=..4] remove pd_ray_hit
tag @s remove pd_fb_shooter
