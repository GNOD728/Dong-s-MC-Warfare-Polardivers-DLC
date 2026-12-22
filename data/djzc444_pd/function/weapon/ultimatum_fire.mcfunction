execute unless score @s djzc444_pd.ult_mag matches 1.. run return run function djzc444_pd:weapon/ultimatum_reload_check
scoreboard players remove @s djzc444_pd.ult_mag 1
scoreboard players set @s djzc444_pd.ult_cd 4
execute if score debug djzc.option matches 1 run scoreboard players set @s djzc444_pd.ult_mag 1
execute if score debug djzc.option matches 1 run scoreboard players set @s djzc444_pd.ult_res 1

# 修复：p0 与 p1 必须都使用 ^ ^ ^ 局部坐标锚定眼睛位置，避免 +1.62m 仰角偏差！
execute anchored eyes positioned ^ ^ ^0 run summon minecraft:marker ~ ~ ~ {Tags:["pd_ult_p0"]}
execute anchored eyes positioned ^ ^ ^1 run summon minecraft:marker ~ ~ ~ {Tags:["pd_ult_p1"]}
execute store result score #u_x0 djzc444_pd.calc run data get entity @e[type=minecraft:marker,tag=pd_ult_p0,limit=1] Pos[0] 1000
execute store result score #u_y0 djzc444_pd.calc run data get entity @e[type=minecraft:marker,tag=pd_ult_p0,limit=1] Pos[1] 1000
execute store result score #u_z0 djzc444_pd.calc run data get entity @e[type=minecraft:marker,tag=pd_ult_p0,limit=1] Pos[2] 1000
execute store result score #u_x1 djzc444_pd.calc run data get entity @e[type=minecraft:marker,tag=pd_ult_p1,limit=1] Pos[0] 1000
execute store result score #u_y1 djzc444_pd.calc run data get entity @e[type=minecraft:marker,tag=pd_ult_p1,limit=1] Pos[1] 1000
execute store result score #u_z1 djzc444_pd.calc run data get entity @e[type=minecraft:marker,tag=pd_ult_p1,limit=1] Pos[2] 1000
scoreboard players add #ult_pid djzc444_pd.pid 1
execute store result score #u_pid djzc444_pd.calc run scoreboard players get #ult_pid djzc444_pd.pid

execute anchored eyes positioned ^ ^ ^1.2 run summon minecraft:marker ~ ~ ~ {Tags:["pd_ult_proj","pd_ult_new"]}
execute anchored eyes positioned ^ ^ ^1.2 run summon minecraft:block_display ~ ~ ~ {Tags:["pd_ult_vis","pd_ult_vis_new"],teleport_duration:1,block_state:{Name:"minecraft:magma_block"},brightness:{sky:15,block:15},view_range:4.0f,transformation:{translation:[-0.24f,-0.24f,-0.24f],scale:[0.48f,0.48f,0.48f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
scoreboard players operation @e[type=minecraft:marker,tag=pd_ult_new,limit=1] djzc444_pd.proj_vx = #u_x1 djzc444_pd.calc
scoreboard players operation @e[type=minecraft:marker,tag=pd_ult_new,limit=1] djzc444_pd.proj_vx -= #u_x0 djzc444_pd.calc
scoreboard players operation @e[type=minecraft:marker,tag=pd_ult_new,limit=1] djzc444_pd.proj_vy = #u_y1 djzc444_pd.calc
scoreboard players operation @e[type=minecraft:marker,tag=pd_ult_new,limit=1] djzc444_pd.proj_vy -= #u_y0 djzc444_pd.calc
scoreboard players operation @e[type=minecraft:marker,tag=pd_ult_new,limit=1] djzc444_pd.proj_vz = #u_z1 djzc444_pd.calc
scoreboard players operation @e[type=minecraft:marker,tag=pd_ult_new,limit=1] djzc444_pd.proj_vz -= #u_z0 djzc444_pd.calc
scoreboard players set @e[type=minecraft:marker,tag=pd_ult_new,limit=1] djzc444_pd.proj_age 0
scoreboard players operation @e[type=minecraft:marker,tag=pd_ult_new,limit=1] djzc444_pd.pid = #u_pid djzc444_pd.calc
scoreboard players operation @e[type=minecraft:block_display,tag=pd_ult_vis_new,limit=1] djzc444_pd.pid = #u_pid djzc444_pd.calc
tag @e[type=minecraft:marker,tag=pd_ult_new] remove pd_ult_new
tag @e[type=minecraft:block_display,tag=pd_ult_vis_new] remove pd_ult_vis_new
kill @e[type=minecraft:marker,tag=pd_ult_p0]
kill @e[type=minecraft:marker,tag=pd_ult_p1]

playsound minecraft:entity.firework_rocket.launch master @a[distance=..48] ~ ~ ~ 1.1 0.55
playsound minecraft:entity.generic.explode master @a[distance=..32] ~ ~ ~ 0.6 0.6
title @s actionbar {text:"[GP-20 最后通牒] 已发射！（重型反装甲弹头）",color:"red"}
