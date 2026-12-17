execute unless entity @e[tag=pd_proj_new] run return 0

tag @e[tag=pd_proj_new,limit=1] add pd_vehicle_sentry
execute at @e[tag=pd_proj_new,limit=1] run summon minecraft:marker ~ ~ ~ {Tags:["pd_proj_marker_new"]}
ride @e[tag=pd_proj_marker_new,limit=1] mount @e[tag=pd_proj_new,limit=1]

scoreboard players set @e[tag=pd_proj_marker_new] djzc444_pd.kind 2
scoreboard players set @e[tag=pd_proj_marker_new] djzc444_pd.landed 0
scoreboard players set @e[tag=pd_proj_marker_new] djzc444_pd.still 0
scoreboard players set @e[tag=pd_proj_marker_new] djzc444_pd.fuse 0
scoreboard players set @e[tag=pd_proj_marker_new] djzc444_pd.team 0
scoreboard players operation @e[tag=pd_proj_marker_new] djzc444_pd.owner = @s djzc444_pd.uid
execute if entity @s[team=CT] run scoreboard players set @e[tag=pd_proj_marker_new] djzc444_pd.team 1
execute if entity @s[team=T] run scoreboard players set @e[tag=pd_proj_marker_new] djzc444_pd.team 2

tag @e[tag=pd_proj_marker_new] add pd_proj
tag @e[tag=pd_proj_new] remove pd_proj_new
tag @e[tag=pd_proj_marker_new] remove pd_proj_marker_new
playsound minecraft:entity.snowball.throw master @a[distance=..24] ~ ~ ~ 0.7 1.0
