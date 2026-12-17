# 毒气地雷信标落地：100 格绿色光柱 + 1.5 秒（30 tick）预警。
scoreboard players set @s djzc444_pd.fuse 30

kill @e[tag=pd_beam_new]
execute at @s run summon minecraft:block_display ~ ~ ~ {Tags:["pd_beam","pd_beam_new"],block_state:{Name:"minecraft:lime_stained_glass"},transformation:{translation:[-0.15f,0f,-0.15f],scale:[0.3f,100f,0.3f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]},brightness:{sky:15,block:15},view_range:4.0f,width:0.3f,height:100f}
scoreboard players operation @e[tag=pd_beam_new,limit=1] djzc444_pd.pid = @s djzc444_pd.pid
scoreboard players set @e[tag=pd_beam_new,limit=1] djzc444_pd.life 8
tag @e[tag=pd_beam_new] remove pd_beam_new

execute at @s run particle minecraft:dust{color:[0.65,1.0,0.1],scale:2.0} ~ ~1 ~ 0.4 1 0.4 0 28 force
execute at @s run playsound minecraft:block.beacon.activate master @a[distance=..48] ~ ~ ~ 0.8 1.5
execute at @s run title @a[distance=..24] actionbar {text:"⚠ 毒气地雷布撒器即将展开",color:"green"}
