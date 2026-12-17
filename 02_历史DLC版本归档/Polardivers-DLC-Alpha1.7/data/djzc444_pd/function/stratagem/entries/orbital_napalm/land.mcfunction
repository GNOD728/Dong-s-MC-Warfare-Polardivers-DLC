# 轨道凝固汽油弹落地：60 tick（3 秒）预警 + 100 格高红色信标光柱（寿命 22 秒，覆盖 3 秒预警 + 15 秒火力网）。
scoreboard players set @s djzc444_pd.fuse 60

kill @e[tag=pd_beam_new]
execute at @s run summon minecraft:block_display ~ ~ ~ {Tags:["pd_beam","pd_beam_new"],block_state:{Name:"minecraft:red_stained_glass"},transformation:{translation:[-0.15f,0f,-0.15f],scale:[0.3f,100f,0.3f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]},brightness:{sky:15,block:15},view_range:4.0f,width:0.3f,height:100f}
scoreboard players operation @e[tag=pd_beam_new,limit=1] djzc444_pd.pid = @s djzc444_pd.pid
scoreboard players set @e[tag=pd_beam_new,limit=1] djzc444_pd.life 22
tag @e[tag=pd_beam_new] remove pd_beam_new

execute at @s run particle minecraft:dust{color:[1.0,0.15,0.02],scale:2.2} ~ ~1 ~ 0.5 1 0.5 0 36 force
execute at @s run particle minecraft:flame ~ ~0.6 ~ 0.4 0.5 0.4 0.04 20 force
execute at @s run playsound minecraft:block.beacon.activate master @a[distance=..64] ~ ~ ~ 1.0 1.2
execute at @s run title @a[distance=..36] actionbar {text:"⚠ 轨道凝固汽油弹火力网已锁定 · 3 秒后覆灭轰炸",color:"red",bold:true}
