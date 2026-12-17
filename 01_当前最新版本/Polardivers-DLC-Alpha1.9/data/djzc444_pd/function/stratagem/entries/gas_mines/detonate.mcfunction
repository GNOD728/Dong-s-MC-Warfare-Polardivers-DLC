# 预警结束：收起绿色信标，部署带 3D 模型的 MD-8 旋转布雷器（GPT-6.3-Astra 建模），以布雷器为中心旋转辐射抛洒 24 枚三环毒气地雷！
function djzc444_pd:stratagem/fx/beam_kill

scoreboard players add #next_pid djzc444_pd.pid 1
kill @e[tag=pd_gas_disp_new]
summon minecraft:marker ~ ~ ~ {Tags:["pd_gas_disp","pd_gas_disp_new"]}
scoreboard players operation @e[type=marker,tag=pd_gas_disp_new,limit=1] djzc444_pd.pid = #next_pid djzc444_pd.pid
scoreboard players operation @e[type=marker,tag=pd_gas_disp_new,limit=1] djzc444_pd.owner = @s djzc444_pd.owner
scoreboard players set @e[type=marker,tag=pd_gas_disp_new,limit=1] djzc444_pd.fuse 24
scoreboard players set @e[type=marker,tag=pd_gas_disp_new,limit=1] djzc444_pd.life 124

kill @e[tag=pd_gd_vis_new]
function djzc444_pd:stratagem/entries/gas_mines/dispenser_spawn
scoreboard players operation @e[type=block_display,tag=pd_gd_vis_new] djzc444_pd.pid = #next_pid djzc444_pd.pid
tag @e[type=block_display,tag=pd_gd_vis_new] remove pd_gd_vis_new
tag @e[type=marker,tag=pd_gas_disp_new] remove pd_gas_disp_new

particle minecraft:explosion ~ ~0.4 ~ 0.4 0.3 0.4 0 1 force
particle minecraft:cloud ~ ~0.3 ~ 0.9 0.2 0.9 0.08 18 force
playsound minecraft:entity.iron_golem.repair master @a[distance=..40] ~ ~ ~ 1.0 1.15
kill @s
