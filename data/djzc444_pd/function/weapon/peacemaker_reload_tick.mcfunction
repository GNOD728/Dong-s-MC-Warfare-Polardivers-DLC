execute if score @s djzc444_pd.peace_rld matches 0 if predicate djzc444_pd:holding_peacemaker if predicate djzc444_pd:input_a if predicate djzc444_pd:input_d if score @s djzc444_pd.peace_mag matches ..14 if score @s djzc444_pd.peace_res matches 1.. run scoreboard players set @s djzc444_pd.peace_rld 30
execute unless score @s djzc444_pd.peace_rld matches 1.. run return 0
scoreboard players remove @s djzc444_pd.peace_rld 1
execute if score @s djzc444_pd.peace_rld matches 1.. run return run title @s actionbar {text:"[P-2 和平制造者] 换弹中 (1.5s)...",color:"yellow"}
scoreboard players set #pm_need djzc444_pd.calc 15
scoreboard players operation #pm_need djzc444_pd.calc -= @s djzc444_pd.peace_mag
execute if score #pm_need djzc444_pd.calc > @s djzc444_pd.peace_res run scoreboard players operation #pm_need djzc444_pd.calc = @s djzc444_pd.peace_res
scoreboard players operation @s djzc444_pd.peace_mag += #pm_need djzc444_pd.calc
scoreboard players operation @s djzc444_pd.peace_res -= #pm_need djzc444_pd.calc
playsound minecraft:block.iron_door.close player @s ~ ~ ~ 0.8 1.7
function djzc444_pd:weapon/peacemaker_hud
