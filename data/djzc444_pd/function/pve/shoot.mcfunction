# 计算准星前方 2.5 格的相对向量。所有临时实体在同一函数内回收。
summon marker ^ ^ ^2.5 {Tags:["pd_pve_aim"]}
execute unless entity @e[type=marker,tag=pd_pve_aim,distance=..3] run return 0
data modify storage djzc444_pd:pve shot set value {Motion:[0.0d,0.0d,0.0d]}
data modify storage djzc444_pd:pve shot.Owner set from entity @s UUID
execute store result score #aim djzc444_pd.pve_calc run data get entity @e[type=marker,tag=pd_pve_aim,distance=..3,limit=1] Pos[0] 1000
execute store result score #from djzc444_pd.pve_calc run data get entity @s Pos[0] 1000
scoreboard players operation #aim djzc444_pd.pve_calc -= #from djzc444_pd.pve_calc
execute store result storage djzc444_pd:pve shot.Motion[0] double 0.001 run scoreboard players get #aim djzc444_pd.pve_calc
execute store result score #aim djzc444_pd.pve_calc run data get entity @e[type=marker,tag=pd_pve_aim,distance=..3,limit=1] Pos[1] 1000
execute store result score #from djzc444_pd.pve_calc run data get entity @s Pos[1] 1000
execute if entity @s[tag=pd_bot_giant] run scoreboard players add #from djzc444_pd.pve_calc 8500
scoreboard players operation #aim djzc444_pd.pve_calc -= #from djzc444_pd.pve_calc
execute store result storage djzc444_pd:pve shot.Motion[1] double 0.001 run scoreboard players get #aim djzc444_pd.pve_calc
execute store result score #aim djzc444_pd.pve_calc run data get entity @e[type=marker,tag=pd_pve_aim,distance=..3,limit=1] Pos[2] 1000
execute store result score #from djzc444_pd.pve_calc run data get entity @s Pos[2] 1000
scoreboard players operation #aim djzc444_pd.pve_calc -= #from djzc444_pd.pve_calc
execute store result storage djzc444_pd:pve shot.Motion[2] double 0.001 run scoreboard players get #aim djzc444_pd.pve_calc
kill @e[type=marker,tag=pd_pve_aim,distance=..3]
execute if entity @s[tag=pd_pve_explosive] run summon firework_rocket ~ ~1.5 ~ {Tags:["pd_pve_projectile","pd_pve_fresh"],ShotAtAngle:1b,LifeTime:18,FireworksItem:{id:"minecraft:firework_rocket",count:1,components:{"minecraft:fireworks":{flight_duration:1,explosions:[{shape:"small_ball",colors:[I;16755200,16711680]}]}}}}
execute unless entity @s[tag=pd_pve_explosive] run summon arrow ~ ~1.5 ~ {Tags:["pd_pve_projectile","pd_pve_fresh"],damage:1.8d,pickup:0b,NoGravity:1b}
execute if entity @s[tag=pd_bot_flame] run data merge entity @e[type=arrow,tag=pd_pve_fresh,distance=..2,limit=1] {Fire:100s}
execute as @e[tag=pd_pve_fresh,distance=..2,limit=1] run function djzc444_pd:pve/launch
execute if entity @s[tag=pd_bot] run function djzc444_pd:pve/bot/kick
execute unless entity @s[tag=pd_bot] run playsound minecraft:item.crossbow.shoot hostile @a[distance=..48] ~ ~ ~ 0.65 1
execute store result score @s djzc444_pd.pve_fire run random value 2..4
execute if entity @s[tag=pd_pve_explosive] run scoreboard players add @s djzc444_pd.pve_fire 2
