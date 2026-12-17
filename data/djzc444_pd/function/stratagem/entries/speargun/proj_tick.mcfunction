# 矛枪箭矢每 tick 追踪：跟随同 pid 箭矢并喷洒青绿毒液尾迹；箭矢插地 (inGround:1b) 或命中实体消失即落点爆发！
scoreboard players operation #cur_pid djzc444_pd.pid = @s djzc444_pd.pid
tag @e[tag=pd_live] remove pd_live
execute as @e[type=arrow,tag=pd_spear_tracked] if score @s djzc444_pd.pid = #cur_pid djzc444_pd.pid run tag @s add pd_live

execute if entity @e[tag=pd_live] at @e[tag=pd_live,limit=1] run tp @s ~ ~ ~
execute if entity @e[tag=pd_live] at @s run particle minecraft:dust{color:[0.2,1.0,0.45],scale:0.95} ~ ~ ~ 0.04 0.04 0.04 0 2 force

tag @s remove pd_spear_boom
execute unless entity @e[tag=pd_live] run tag @s add pd_spear_boom
execute if entity @e[tag=pd_live,nbt={inGround:1b}] run tag @s add pd_spear_boom
scoreboard players remove @s djzc444_pd.life 1
execute if score @s djzc444_pd.life matches ..0 run tag @s add pd_spear_boom

execute if entity @s[tag=pd_spear_boom] at @s run function djzc444_pd:stratagem/entries/speargun/impact
