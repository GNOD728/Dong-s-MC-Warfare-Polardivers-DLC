execute unless score @s djzc444_pd.ult_mag matches 1.. run return run function djzc444_pd:weapon/ultimatum_reload_check
scoreboard players remove @s djzc444_pd.ult_mag 1
scoreboard players set @s djzc444_pd.ult_cd 4
execute if score debug djzc.option matches 1 run scoreboard players set @s djzc444_pd.ult_mag 1
execute if score debug djzc.option matches 1 run scoreboard players set @s djzc444_pd.ult_res 1

# 计算单位视线方向向量 * 1000（20 m/s = 1.0 格/tick）
execute anchored eyes positioned ~ ~ ~ run summon minecraft:marker ~ ~ ~ {Tags:["pd_ult_p0"]}
execute anchored eyes positioned ^ ^ ^1 run summon minecraft:marker ~ ~ ~ {Tags:["pd_ult_p1"]}
execute store result score #u_x0 djzc444_pd.calc run data get entity @e[type=minecraft:marker,tag=pd_ult_p0,limit=1] Pos[0] 1000
execute store result score #u_y0 djzc444_pd.calc run data get entity @e[type=minecraft:marker,tag=pd_ult_p0,limit=1] Pos[1] 1000
execute store result score #u_z0 djzc444_pd.calc run data get entity @e[type=minecraft:marker,tag=pd_ult_p0,limit=1] Pos[2] 1000
execute store result score #u_x1 djzc444_pd.calc run data get entity @e[type=minecraft:marker,tag=pd_ult_p1,limit=1] Pos[0] 1000
execute store result score #u_y1 djzc444_pd.calc run data get entity @e[type=minecraft:marker,tag=pd_ult_p1,limit=1] Pos[1] 1000
execute store result score #u_z1 djzc444_pd.calc run data get entity @e[type=minecraft:marker,tag=pd_ult_p1,limit=1] Pos[2] 1000
execute store result score #u_owner djzc444_pd.calc run scoreboard players get @s djzc444_pd.uid

execute anchored eyes positioned ^ ^ ^1.2 run summon minecraft:marker ~ ~ ~ {Tags:["pd_ult_proj","pd_ult_new"]}
scoreboard players operation @e[type=minecraft:marker,tag=pd_ult_new,limit=1] djzc444_pd.proj_vx = #u_x1 djzc444_pd.calc
scoreboard players operation @e[type=minecraft:marker,tag=pd_ult_new,limit=1] djzc444_pd.proj_vx -= #u_x0 djzc444_pd.calc
scoreboard players operation @e[type=minecraft:marker,tag=pd_ult_new,limit=1] djzc444_pd.proj_vy = #u_y1 djzc444_pd.calc
scoreboard players operation @e[type=minecraft:marker,tag=pd_ult_new,limit=1] djzc444_pd.proj_vy -= #u_y0 djzc444_pd.calc
scoreboard players operation @e[type=minecraft:marker,tag=pd_ult_new,limit=1] djzc444_pd.proj_vz = #u_z1 djzc444_pd.calc
scoreboard players operation @e[type=minecraft:marker,tag=pd_ult_new,limit=1] djzc444_pd.proj_vz -= #u_z0 djzc444_pd.calc
scoreboard players set @e[type=minecraft:marker,tag=pd_ult_new,limit=1] djzc444_pd.proj_age 0
scoreboard players operation @e[type=minecraft:marker,tag=pd_ult_new,limit=1] djzc444_pd.uid = #u_owner djzc444_pd.calc
tag @e[type=minecraft:marker,tag=pd_ult_new] remove pd_ult_new
kill @e[type=minecraft:marker,tag=pd_ult_p0]
kill @e[type=minecraft:marker,tag=pd_ult_p1]

playsound minecraft:entity.firework_rocket.launch master @a[distance=..48] ~ ~ ~ 1.1 0.55
playsound minecraft:entity.generic.explode master @a[distance=..32] ~ ~ ~ 0.6 0.6
title @s actionbar {text:"[GP-20 最后通牒] 已发射！（重型反装甲弹头）",color:"red"}
