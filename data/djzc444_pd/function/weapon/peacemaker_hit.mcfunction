tag @s add pd_fb_shooter
execute as @e[tag=pd_peace_hit,distance=..4,sort=nearest,limit=1] at @s run function djzc444_pd:weapon/hit_feedback_pre
damage @e[tag=pd_peace_hit,distance=..4,sort=nearest,limit=1] 10 minecraft:player_attack by @a[tag=pd_peace_shooter,limit=1]
execute as @e[tag=pd_peace_hit,distance=..4,sort=nearest,limit=1] at @s run function djzc444_pd:weapon/hit_feedback_post
execute at @e[tag=pd_peace_hit,distance=..4,sort=nearest,limit=1] run particle minecraft:crit ~ ~1 ~ 0.2 0.3 0.2 0.1 6 force
tag @e[tag=pd_peace_hit,distance=..4] remove pd_peace_hit
tag @s remove pd_fb_shooter
