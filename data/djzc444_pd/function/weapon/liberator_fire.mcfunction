scoreboard players set @s djzc444_pd.lib_cd 1
execute unless score debug djzc.option matches 1 run scoreboard players remove @s djzc444_pd.lib_ammo 1
playsound minecraft:entity.firework_rocket.blast player @a[distance=..48] ~ ~ ~ 0.9 1.75
execute anchored eyes run particle minecraft:electric_spark ^ ^-0.1 ^0.8 0.05 0.05 0.05 0.08 5
execute anchored eyes run particle minecraft:smoke ^ ^-0.1 ^0.8 0.04 0.04 0.04 0.02 3
tag @s add pd_shooter
scoreboard players set #steps djzc444_pd.lib_cd 120
execute anchored eyes positioned ^ ^ ^0.6 anchored feet run function djzc444_pd:weapon/ray
tag @s remove pd_shooter
scoreboard players set #rc_lvl djzc444_pd.calc 1
function djzc444_pd:weapon/recoil_apply
execute unless score @s djzc444_pd.seq_len matches 1.. unless score debug djzc.option matches 1 run title @s actionbar [{text:"AR-23 解放者 ",color:"gold"},{text:"[",color:"yellow"},{score:{name:"@s",objective:"djzc444_pd.lib_ammo"},color:"yellow"},{text:"/400]",color:"yellow"}]
execute unless score @s djzc444_pd.seq_len matches 1.. if score debug djzc.option matches 1 run title @s actionbar [{text:"AR-23 解放者 ",color:"gold"},{text:"[DEBUG 无限弹药]",color:"green"}]
