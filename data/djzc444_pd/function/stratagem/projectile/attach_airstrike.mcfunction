# 飞鹰空袭：绑定独立 marker，并记录投掷者水平朝向（1=面朝南北→东西横扫20×12，2=面朝东西→南北横扫12×20）
execute unless entity @e[tag=pd_proj_new,limit=1] run return 0

tag @e[tag=pd_proj_new,limit=1] add pd_ball_tracked
scoreboard players add #next_pid djzc444_pd.pid 1
scoreboard players operation @e[tag=pd_proj_new,limit=1] djzc444_pd.pid = #next_pid djzc444_pd.pid

kill @e[tag=pd_proj_marker_new]
execute at @e[tag=pd_proj_new,limit=1] run summon minecraft:marker ~ ~ ~ {Tags:["pd_proj","pd_proj_marker_new"]}
scoreboard players operation @e[tag=pd_proj_marker_new,limit=1] djzc444_pd.pid = #next_pid djzc444_pd.pid
scoreboard players set @e[tag=pd_proj_marker_new,limit=1] djzc444_pd.kind 4
scoreboard players set @e[tag=pd_proj_marker_new,limit=1] djzc444_pd.landed 0
scoreboard players set @e[tag=pd_proj_marker_new,limit=1] djzc444_pd.fuse 0
scoreboard players set @e[tag=pd_proj_marker_new,limit=1] djzc444_pd.team 0
scoreboard players set @e[tag=pd_proj_marker_new,limit=1] djzc444_pd.orient 1
execute if entity @s[y_rotation=45..135] run scoreboard players set @e[tag=pd_proj_marker_new,limit=1] djzc444_pd.orient 2
execute if entity @s[y_rotation=-135..-45] run scoreboard players set @e[tag=pd_proj_marker_new,limit=1] djzc444_pd.orient 2
scoreboard players operation @e[tag=pd_proj_marker_new,limit=1] djzc444_pd.owner = @s djzc444_pd.uid
execute if entity @s[team=CT] run scoreboard players set @e[tag=pd_proj_marker_new,limit=1] djzc444_pd.team 1
execute if entity @s[team=T] run scoreboard players set @e[tag=pd_proj_marker_new,limit=1] djzc444_pd.team 2

tag @e[tag=pd_proj_marker_new] remove pd_proj_marker_new
tag @e[tag=pd_proj_new] remove pd_proj_new
tag @s add pd_threw_ok
playsound minecraft:entity.snowball.throw master @a[distance=..24] ~ ~ ~ 0.7 1.1
