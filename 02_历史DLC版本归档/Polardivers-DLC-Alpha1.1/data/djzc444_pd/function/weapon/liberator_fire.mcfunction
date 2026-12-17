scoreboard players set @s djzc444_pd.lib_cd 5
scoreboard players remove @s djzc444_pd.lib_ammo 1
playsound minecraft:entity.firework_rocket.blast player @a[distance=..48] ~ ~ ~ 1 1.7
execute anchored eyes run particle minecraft:electric_spark ^ ^-0.1 ^0.8 0.05 0.05 0.05 0.08 6
execute anchored eyes run particle minecraft:smoke ^ ^-0.1 ^0.8 0.04 0.04 0.04 0.02 4
tag @s add pd_shooter
scoreboard players set #steps djzc444_pd.lib_cd 120
execute anchored eyes positioned ^ ^ ^0.6 run function djzc444_pd:weapon/ray
tag @s remove pd_shooter
execute unless score @s djzc444_pd.seq_len matches 1.. run title @s actionbar [{text:"AR-23 解放者 ",color:"gold"},{text:"[",color:"yellow"},{score:{name:"@s",objective:"djzc444_pd.lib_ammo"},color:"yellow"},{text:"/180]",color:"yellow"}]
scoreboard players set #damage djzc444_pd.lib_cd 180
execute store result storage djzc444_pd:weapon damage int 1 run scoreboard players operation #damage djzc444_pd.lib_cd -= @s djzc444_pd.lib_ammo
function djzc444_pd:weapon/durability with storage djzc444_pd:weapon
