execute if score @s djzc444_pd.peace_rld matches 1.. run return run playsound minecraft:block.dispenser.fail player @s ~ ~ ~ 0.7 1.3
execute unless score @s djzc444_pd.peace_mag matches 1.. run return run function djzc444_pd:weapon/peacemaker_empty
function djzc444_pd:weapon/peacemaker_fire
execute if score @s djzc444_pd.peace_mag matches 1.. run scoreboard players set @s djzc444_pd.peace_burst 1
scoreboard players set @s djzc444_pd.peace_cd 3
