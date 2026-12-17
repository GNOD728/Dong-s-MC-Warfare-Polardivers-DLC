scoreboard players set @s djzc444_pd.lib_cd 3
scoreboard players remove @s djzc444_pd.lib_ammo 1
playsound minecraft:entity.firework_rocket.blast player @a[distance=..48] ~ ~ ~ 1 1.7
execute anchored eyes run particle minecraft:electric_spark ^ ^-0.1 ^0.8 0.05 0.05 0.05 0.08 6
execute anchored eyes run particle minecraft:smoke ^ ^-0.1 ^0.8 0.04 0.04 0.04 0.02 4
scoreboard players set #steps djzc444_pd.lib_cd 240
execute anchored eyes positioned ^ ^ ^ anchored feet run function djzc444_pd:weapon/ray
execute if score @s djzc444_pd.lib_ammo matches 0 run tellraw @s {text:"解放者弹药耗尽，已回收。",color:"gold"}
execute if score @s djzc444_pd.lib_ammo matches 0 run return run clear @s *[minecraft:custom_data~{tags:["pd_liberator"]}]
scoreboard players set #damage djzc444_pd.lib_cd 300
execute store result storage djzc444_pd:weapon damage int 1 run scoreboard players operation #damage djzc444_pd.lib_cd -= @s djzc444_pd.lib_ammo
function djzc444_pd:weapon/durability with storage djzc444_pd:weapon
