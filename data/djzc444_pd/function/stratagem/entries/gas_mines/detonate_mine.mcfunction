# 单枚毒气地雷引爆：移除地雷模型与受击体，生成 8 秒（160 tick）半径 4.5 格毒气云（每秒 7.5 伤 = 每 0.5s 3.75 伤）。
execute as @e[type=block_display,tag=pd_gm_vis] if score @s djzc444_pd.pid = #cur_pid djzc444_pd.pid run kill @s
execute as @e[type=slime,tag=pd_gm_hb] if score @s djzc444_pd.pid = #cur_pid djzc444_pd.pid run kill @s

particle minecraft:explosion ~ ~0.4 ~ 0.3 0.3 0.3 0 1 force
particle minecraft:dust{color:[0.65,1.0,0.1],scale:2.4} ~ ~0.8 ~ 1.6 0.6 1.6 0 36 force
playsound minecraft:entity.generic.explode master @a[distance=..40] ~ ~ ~ 0.75 1.35
playsound minecraft:block.fire.extinguish master @a[distance=..32] ~ ~ ~ 0.8 0.9

kill @e[tag=pd_gas_cloud_new]
summon minecraft:marker ~ ~ ~ {Tags:["pd_gas_cloud","pd_gas_cloud_new"]}
scoreboard players operation @e[type=marker,tag=pd_gas_cloud_new,limit=1] djzc444_pd.owner = @s djzc444_pd.owner
scoreboard players set @e[type=marker,tag=pd_gas_cloud_new,limit=1] djzc444_pd.kind 1
scoreboard players set @e[type=marker,tag=pd_gas_cloud_new,limit=1] djzc444_pd.life 160
tag @e[type=marker,tag=pd_gas_cloud_new] remove pd_gas_cloud_new

kill @s
