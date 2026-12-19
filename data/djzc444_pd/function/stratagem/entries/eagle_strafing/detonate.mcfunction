# 飞鹰扫射启动：沿信标记录朝向（或最近玩家朝向）从后方 4 格向前推进 10 波
function djzc444_pd:stratagem/fx/beam_kill
kill @e[tag=pd_strafing_new]
execute rotated ~ 0 positioned ^ ^ ^-4.0 run summon minecraft:marker ~ ~ ~ {Tags:["pd_strafing_wave","pd_strafing_new"]}
execute rotated ~ 0 positioned ^ ^ ^-4.0 run tp @e[type=marker,tag=pd_strafing_new,limit=1] ~ ~ ~ ~ 0
scoreboard players operation @e[type=marker,tag=pd_strafing_new,limit=1] djzc444_pd.owner = @s djzc444_pd.owner
scoreboard players set @e[type=marker,tag=pd_strafing_new,limit=1] djzc444_pd.fuse 10
scoreboard players set @e[type=marker,tag=pd_strafing_new,limit=1] djzc444_pd.life 0
tag @e[type=marker,tag=pd_strafing_new] remove pd_strafing_new

playsound minecraft:entity.ender_dragon.flap master @a[distance=..72] ~ ~8 ~ 1.2 1.2
kill @s
