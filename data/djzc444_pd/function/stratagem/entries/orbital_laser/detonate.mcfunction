# 轨道激光起爆：召唤持续 15s (300 tick) 的自动追踪激光柱 + 倾斜 15° 黄色高能光束实体
function djzc444_pd:stratagem/fx/beam_kill
kill @e[tag=pd_olaser_new]
summon minecraft:marker ~ ~ ~ {Tags:["pd_olaser","pd_olaser_new"]}
scoreboard players operation @e[type=marker,tag=pd_olaser_new,limit=1] djzc444_pd.pid = @s djzc444_pd.pid
scoreboard players operation @e[type=marker,tag=pd_olaser_new,limit=1] djzc444_pd.owner = @s djzc444_pd.owner
scoreboard players operation @e[type=marker,tag=pd_olaser_new,limit=1] djzc444_pd.team = @s djzc444_pd.team
scoreboard players set @e[type=marker,tag=pd_olaser_new,limit=1] djzc444_pd.life 300
tag @e[type=marker,tag=pd_olaser_new] remove pd_olaser_new

kill @e[tag=pd_olaser_vis_new]
summon minecraft:block_display ~ ~ ~ {Tags:["pd_olaser_vis","pd_olaser_vis_new"],teleport_duration:1,block_state:{Name:"minecraft:yellow_stained_glass"},brightness:{sky:15,block:15},view_range:6.0f,transformation:{translation:[-0.55f,0.0f,-0.55f],scale:[1.1f,80.0f,1.1f],left_rotation:[0.0f,0.0f,0.1305f,0.9914f],right_rotation:[0.0f,0.0f,0.0f,1.0f]}}
scoreboard players operation @e[type=block_display,tag=pd_olaser_vis_new,limit=1] djzc444_pd.pid = @s djzc444_pd.pid
tag @e[type=block_display,tag=pd_olaser_vis_new] remove pd_olaser_vis_new

playsound minecraft:entity.elder_guardian.curse master @a[distance=..80] ~ ~ ~ 1.3 0.65
kill @s
