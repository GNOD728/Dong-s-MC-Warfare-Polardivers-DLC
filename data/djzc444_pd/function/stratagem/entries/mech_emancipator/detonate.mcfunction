# 3 秒预警结束：在信标正上方 y+28 召唤鹈鹕一号运输机垂直降落悬停至 y+8.5，原地离地 5 格垂直投放解放者外骨骼！
kill @e[tag=pd_pelican_new]
summon minecraft:marker ~ ~28 ~ {Tags:["pd_pelican","pd_pelican_new"]}
scoreboard players operation @e[type=marker,tag=pd_pelican_new,limit=1] djzc444_pd.pid = @s djzc444_pd.pid
scoreboard players operation @e[type=marker,tag=pd_pelican_new,limit=1] djzc444_pd.owner = @s djzc444_pd.owner
scoreboard players operation @e[type=marker,tag=pd_pelican_new,limit=1] djzc444_pd.team = @s djzc444_pd.team
scoreboard players set @e[type=marker,tag=pd_pelican_new,limit=1] djzc444_pd.fuse 105

execute at @e[type=marker,tag=pd_pelican_new,limit=1] run function djzc444_pd:stratagem/entries/mech_emancipator/pelican_spawn
scoreboard players operation @e[type=block_display,tag=pd_pelican_part_new] djzc444_pd.pid = @s djzc444_pd.pid
tag @e[type=block_display,tag=pd_pelican_part_new] remove pd_pelican_part_new
tag @e[type=marker,tag=pd_pelican_new] remove pd_pelican_new

playsound minecraft:entity.ender_dragon.flap master @a[distance=..80] ~ ~18 ~ 1.2 0.7
kill @s
