# 绑定箭矢 pid 并召唤独立 marker 追踪器，直到箭矢命中实体或插地瞬间爆发毒雾气。
execute unless entity @e[tag=pd_spear_new,limit=1] run return 0

tag @e[tag=pd_spear_new,limit=1] add pd_spear_tracked
scoreboard players add #next_pid djzc444_pd.pid 1
scoreboard players operation @e[tag=pd_spear_new,limit=1] djzc444_pd.pid = #next_pid djzc444_pd.pid
data modify entity @e[tag=pd_spear_new,limit=1] pickup set value 0b

kill @e[tag=pd_spear_proj_new]
execute at @e[tag=pd_spear_new,limit=1] run summon minecraft:marker ~ ~ ~ {Tags:["pd_spear_proj","pd_spear_proj_new"]}
scoreboard players operation @e[type=marker,tag=pd_spear_proj_new,limit=1] djzc444_pd.pid = #next_pid djzc444_pd.pid
scoreboard players operation @e[type=marker,tag=pd_spear_proj_new,limit=1] djzc444_pd.owner = @s djzc444_pd.uid
scoreboard players set @e[type=marker,tag=pd_spear_proj_new,limit=1] djzc444_pd.life 80

tag @e[tag=pd_spear_proj_new] remove pd_spear_proj_new
tag @e[tag=pd_spear_new] remove pd_spear_new
playsound minecraft:item.crossbow.shoot master @a[distance=..32] ~ ~ ~ 1.0 0.85
