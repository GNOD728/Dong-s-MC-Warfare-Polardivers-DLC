execute unless score @s djzc444_pd.peace_mag matches 1.. run return run function djzc444_pd:weapon/peacemaker_empty
scoreboard players remove @s djzc444_pd.peace_mag 1
execute if score debug djzc.option matches 1 run scoreboard players set @s djzc444_pd.peace_mag 15
execute if score debug djzc.option matches 1 run scoreboard players set @s djzc444_pd.peace_res 120
tag @s add pd_peace_shooter
scoreboard players set #pm_dist djzc444_pd.calc 0
execute anchored eyes positioned ^ ^ ^1 run function djzc444_pd:weapon/peacemaker_ray
tag @s remove pd_peace_shooter
execute anchored eyes positioned ^-0.22 ^-0.13 ^1.18 run function djzc444_pd:weapon/muzzle_fx
playsound minecraft:entity.arrow.shoot player @a[distance=..24] ~ ~ ~ 0.8 1.8
function djzc444_pd:weapon/peacemaker_hud
