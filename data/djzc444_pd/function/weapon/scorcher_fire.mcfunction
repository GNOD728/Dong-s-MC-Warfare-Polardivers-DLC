execute if score @s djzc444_pd.scorch_rld matches 1.. run return run playsound minecraft:block.dispenser.fail player @s ~ ~ ~ 0.8 1.2
execute unless score @s djzc444_pd.scorch_mag matches 1.. run return run function djzc444_pd:weapon/scorcher_empty
scoreboard players remove @s djzc444_pd.scorch_mag 1
# 连射：350 RPM ≈ 3 tick 间隔
scoreboard players set @s djzc444_pd.scorch_cd 3
execute if score debug djzc.option matches 1 run scoreboard players set @s djzc444_pd.scorch_mag 20
execute if score debug djzc.option matches 1 run scoreboard players set @s djzc444_pd.scorch_res 100

tag @s add pd_scorch_shooter
scoreboard players set #sc_dist djzc444_pd.calc 0
scoreboard players set #sc_hit djzc444_pd.calc 0
execute anchored eyes positioned ^ ^ ^1 run function djzc444_pd:weapon/scorcher_ray
tag @s remove pd_scorch_shooter
execute anchored eyes positioned ^-0.22 ^-0.13 ^1.18 run function djzc444_pd:weapon/muzzle_fx
scoreboard players set #rc_lvl djzc444_pd.calc 1
function djzc444_pd:weapon/recoil_apply

playsound minecraft:entity.illusioner.cast_spell player @a[distance=..32] ~ ~ ~ 0.9 1.6
playsound minecraft:entity.generic.explode player @a[distance=..24] ~ ~ ~ 0.35 1.9
function djzc444_pd:weapon/scorcher_hud
