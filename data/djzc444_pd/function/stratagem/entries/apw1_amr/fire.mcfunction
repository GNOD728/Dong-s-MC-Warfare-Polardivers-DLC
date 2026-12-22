# APW-1 反器材步枪开火：4~5 发/秒（4 tick 冷却），400 格穿盾高速射线，无火焰粒子。
scoreboard players set @s djzc444_pd.amr_cd 4
execute unless score debug djzc.option matches 1 run scoreboard players remove @s djzc444_pd.amr_ammo 1

playsound minecraft:entity.firework_rocket.large_blast player @a[distance=..64] ~ ~ ~ 1.1 1.4
playsound minecraft:block.anvil.land player @s ~ ~ ~ 0.25 1.8
execute anchored eyes positioned ^-0.22 ^-0.13 ^1.18 run function djzc444_pd:weapon/muzzle_fx

tag @s add pd_shooter
scoreboard players set #steps djzc444_pd.amr_cd 400
execute anchored eyes positioned ^ ^ ^0.8 anchored feet run function djzc444_pd:stratagem/entries/apw1_amr/ray
tag @s remove pd_shooter
scoreboard players set #rc_lvl djzc444_pd.calc 3
function djzc444_pd:weapon/recoil_apply

execute unless score @s djzc444_pd.seq_len matches 1.. unless score debug djzc.option matches 1 run title @s actionbar [{text:"APW-1 反器材步枪 ",color:"aqua"},{text:"[",color:"white"},{score:{name:"@s",objective:"djzc444_pd.amr_ammo"},color:"yellow"},{text:"/25]",color:"white"}]
execute unless score @s djzc444_pd.seq_len matches 1.. if score debug djzc.option matches 1 run title @s actionbar [{text:"APW-1 反器材步枪 ",color:"aqua"},{text:"[DEBUG 无限弹药]",color:"green"}]
