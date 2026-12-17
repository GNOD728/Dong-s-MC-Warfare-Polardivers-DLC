# 飞鹰 500kg 落地：清理鸡蛋可能孵出的小鸡，亮起红色信标柱，1 秒后起爆。
execute at @s run kill @e[type=chicken,nbt={Age:-24000},distance=..2]
scoreboard players set @s djzc444_pd.fuse 20

execute at @s run summon minecraft:block_display ~ ~ ~ {Tags:["pd_beam"],block_state:{Name:"minecraft:red_stained_glass"},transformation:{translation:[0f,0f,0f],scale:[1f,16f,1f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]},brightness:{sky:15,block:15},width:1f,height:16f}
execute at @s run particle minecraft:dust{color:[1.0,0.1,0.05],scale:1.5} ~ ~1 ~ 0.4 1 0.4 0 20 force
execute at @s run playsound minecraft:block.beacon.activate master @a[distance=..48] ~ ~ ~ 0.8 1.6
execute at @s run title @a[distance=..24] actionbar {text:"⚠ 飞鹰 500kg 已标记",color:"red"}
