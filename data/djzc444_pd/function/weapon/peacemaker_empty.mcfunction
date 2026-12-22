execute if score @s djzc444_pd.peace_res matches 1.. run scoreboard players set @s djzc444_pd.peace_rld 30
execute if score @s djzc444_pd.peace_res matches 1.. run return run title @s actionbar {text:"[P-2 和平制造者] 自动换弹中 (1.5s)...",color:"yellow"}
playsound minecraft:block.dispenser.fail player @s ~ ~ ~ 0.9 1.0
title @s actionbar {text:"[P-2 和平制造者] 弹药耗尽 (0/0)",color:"red"}
