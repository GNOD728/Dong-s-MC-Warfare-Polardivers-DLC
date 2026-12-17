# 堡垒坦克歼击车：精确识别刚飞出的、带 pd_ball_bastion 组件的未追踪雪球。
kill @e[tag=pd_proj_new]
tag @e[type=snowball,tag=!pd_ball_tracked,nbt={Item:{components:{"minecraft:custom_data":{tags:["pd_ball_bastion"]}}}},distance=..8,sort=nearest,limit=1] add pd_proj_new
execute if entity @e[tag=pd_proj_new] run function djzc444_pd:stratagem/projectile/attach_bastion
