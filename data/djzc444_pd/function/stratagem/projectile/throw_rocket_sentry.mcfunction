tag @e[tag=pd_proj_new] remove pd_proj_new
tag @e[type=snowball,tag=!pd_ball_tracked,nbt={Item:{components:{"minecraft:custom_data":{tags:["pd_ball_rocket_sentry"]}}}},distance=..8,sort=nearest,limit=1] add pd_proj_new
execute if entity @e[tag=pd_proj_new] run function djzc444_pd:stratagem/projectile/attach_rocket_sentry
