execute unless entity @s[tag=pd_editing] run return run scoreboard players reset @s djzc444_pd.ui
execute unless score debug djzc.option matches 1 unless predicate djzc444:height_under40 run return run scoreboard players reset @s djzc444_pd.ui
execute if score @s djzc444_pd.ui matches 99 run return run function djzc444_pd:class/confirm
execute if score @s djzc444_pd.ui matches 1..3 run tag @s remove pd_pick_light
execute if score @s djzc444_pd.ui matches 1..3 run tag @s remove pd_pick_medium
execute if score @s djzc444_pd.ui matches 1..3 run tag @s remove pd_pick_heavy
execute if score @s djzc444_pd.ui matches 1 run tag @s add pd_pick_light
execute if score @s djzc444_pd.ui matches 2 run tag @s add pd_pick_medium
execute if score @s djzc444_pd.ui matches 3 run tag @s add pd_pick_heavy
execute if score @s djzc444_pd.ui matches 11 run tag @s add pd_pick_r
execute if score @s djzc444_pd.ui matches 10 run tag @s remove pd_pick_r
execute if score @s djzc444_pd.ui matches 21 run tag @s add pd_pick_g
execute if score @s djzc444_pd.ui matches 20 run tag @s remove pd_pick_g
execute if score @s djzc444_pd.ui matches 31 run tag @s add pd_pick_b
execute if score @s djzc444_pd.ui matches 30 run tag @s remove pd_pick_b
function djzc444_pd:dialog/loadout_menu
