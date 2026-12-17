# 解放者外骨骼信标落地：60 tick（3 秒）预警 + 100 格高蓝色信标光柱（寿命 14 秒，覆盖预警与鹈鹕号飞入空投）。
scoreboard players set @s djzc444_pd.fuse 60

kill @e[tag=pd_beam_new]
execute at @s run summon minecraft:block_display ~ ~ ~ {Tags:["pd_beam","pd_beam_new"],block_state:{Name:"minecraft:light_blue_stained_glass"},transformation:{translation:[-0.15f,0f,-0.15f],scale:[0.3f,100f,0.3f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]},brightness:{sky:15,block:15},view_range:4.0f,width:0.3f,height:100f}
scoreboard players operation @e[tag=pd_beam_new,limit=1] djzc444_pd.pid = @s djzc444_pd.pid
scoreboard players set @e[tag=pd_beam_new,limit=1] djzc444_pd.life 14
tag @e[tag=pd_beam_new] remove pd_beam_new

execute at @s run particle minecraft:dust{color:[0.15,0.75,1.0],scale:2.2} ~ ~1 ~ 0.4 1 0.4 0 32 force
execute at @s run playsound minecraft:block.beacon.activate master @a[distance=..56] ~ ~ ~ 0.9 1.4
execute at @s run title @a[distance=..32] actionbar {text:"✈ 鹈鹕一号正在接近 · 解放者外骨骼即将空投",color:"aqua",bold:true}
