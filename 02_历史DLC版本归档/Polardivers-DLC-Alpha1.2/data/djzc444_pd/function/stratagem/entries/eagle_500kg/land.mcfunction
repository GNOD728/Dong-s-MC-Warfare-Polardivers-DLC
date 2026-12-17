# 飞鹰 500kg 落地：30 tick 红色信标光柱，1.5 秒后起爆。
scoreboard players set @s djzc444_pd.fuse 30

kill @e[tag=pd_beam_new]
execute at @s run summon minecraft:block_display ~ ~ ~ {Tags:["pd_beam","pd_beam_new"],block_state:{Name:"minecraft:red_stained_glass"},transformation:{translation:[-0.15f,0f,-0.15f],scale:[0.3f,100f,0.3f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]},brightness:{sky:15,block:15},view_range:4.0f,width:0.3f,height:100f}
scoreboard players operation @e[tag=pd_beam_new,limit=1] djzc444_pd.pid = @s djzc444_pd.pid
scoreboard players set @e[tag=pd_beam_new,limit=1] djzc444_pd.life 10
tag @e[tag=pd_beam_new] remove pd_beam_new

execute at @s run particle minecraft:dust{color:[1.0,0.1,0.05],scale:2.0} ~ ~1 ~ 0.4 1 0.4 0 30 force
execute at @s run particle minecraft:end_rod ~ ~1 ~ 0.2 1 0.2 0.02 20 force
execute at @s run playsound minecraft:block.beacon.activate master @a[distance=..48] ~ ~ ~ 0.8 1.6
execute at @s run title @a[distance=..24] actionbar {text:"⚠ 飞鹰 500kg 已标记 · 1.5 秒起爆",color:"red"}
