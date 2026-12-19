execute unless entity @s[tag=pd_editing] run return run scoreboard players reset @s djzc444_pd.ui
execute unless score debug djzc.option matches 1 unless predicate djzc444:height_under40 run return run scoreboard players reset @s djzc444_pd.ui
execute if score @s djzc444_pd.ui matches 99 run return run function djzc444_pd:class/confirm

# 护甲选择（1=轻甲, 2=中甲, 3=重甲）
execute if score @s djzc444_pd.ui matches 1..3 run tag @s remove pd_pick_light
execute if score @s djzc444_pd.ui matches 1..3 run tag @s remove pd_pick_medium
execute if score @s djzc444_pd.ui matches 1..3 run tag @s remove pd_pick_heavy
execute if score @s djzc444_pd.ui matches 1 run tag @s add pd_pick_light
execute if score @s djzc444_pd.ui matches 2 run tag @s add pd_pick_medium
execute if score @s djzc444_pd.ui matches 3 run tag @s add pd_pick_heavy

# 一键清空所有战备槽（ui=10）
execute if score @s djzc444_pd.ui matches 10 run scoreboard players set @s djzc444_pd.pick_r 0
execute if score @s djzc444_pd.ui matches 10 run scoreboard players set @s djzc444_pd.pick_g 0
execute if score @s djzc444_pd.ui matches 10 run scoreboard players set @s djzc444_pd.pick_b 0

# 自由添加任意战备到空槽位（11..21 → 战备 ID 1..11，支持纯红、一蓝二绿等任意组合）
scoreboard players set #add djzc444_pd.calc 0
execute if score @s djzc444_pd.ui matches 11 run scoreboard players set #add djzc444_pd.calc 1
execute if score @s djzc444_pd.ui matches 12 run scoreboard players set #add djzc444_pd.calc 2
execute if score @s djzc444_pd.ui matches 13 run scoreboard players set #add djzc444_pd.calc 3
execute if score @s djzc444_pd.ui matches 14 run scoreboard players set #add djzc444_pd.calc 4
execute if score @s djzc444_pd.ui matches 15 run scoreboard players set #add djzc444_pd.calc 5
execute if score @s djzc444_pd.ui matches 16 run scoreboard players set #add djzc444_pd.calc 6
execute if score @s djzc444_pd.ui matches 17 run scoreboard players set #add djzc444_pd.calc 7
execute if score @s djzc444_pd.ui matches 18 run scoreboard players set #add djzc444_pd.calc 8
execute if score @s djzc444_pd.ui matches 19 run scoreboard players set #add djzc444_pd.calc 9
execute if score @s djzc444_pd.ui matches 20 run scoreboard players set #add djzc444_pd.calc 10
execute if score @s djzc444_pd.ui matches 21 run scoreboard players set #add djzc444_pd.calc 11
execute if score @s djzc444_pd.ui matches 22 run scoreboard players set #add djzc444_pd.calc 12
execute if score @s djzc444_pd.ui matches 23 run scoreboard players set #add djzc444_pd.calc 13
execute if score @s djzc444_pd.ui matches 24 run scoreboard players set #add djzc444_pd.calc 14
execute if score @s djzc444_pd.ui matches 25 run scoreboard players set #add djzc444_pd.calc 15
execute if score @s djzc444_pd.ui matches 26 run scoreboard players set #add djzc444_pd.calc 16
execute if score @s djzc444_pd.ui matches 27 run scoreboard players set #add djzc444_pd.calc 17
execute if score #add djzc444_pd.calc matches 1..17 run function djzc444_pd:class/pick_slot

function djzc444_pd:dialog/loadout_menu
