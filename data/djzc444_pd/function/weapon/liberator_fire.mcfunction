execute unless score debug djzc.option matches 1 run scoreboard players remove @s djzc444_pd.lib_ammo 1
playsound minecraft:entity.firework_rocket.blast player @a[distance=..48] ~ ~ ~ 0.9 1.75
execute anchored eyes positioned ^-0.22 ^-0.13 ^1.18 run function djzc444_pd:weapon/muzzle_fx
tag @s add pd_shooter
scoreboard players set #steps djzc444_pd.lib_cd 120
execute anchored eyes positioned ^ ^ ^0.6 anchored feet run function djzc444_pd:weapon/ray
tag @s remove pd_shooter
scoreboard players set #rc_lvl djzc444_pd.calc 1
function djzc444_pd:weapon/recoil_apply
function djzc444_pd:weapon/liberator_hud
