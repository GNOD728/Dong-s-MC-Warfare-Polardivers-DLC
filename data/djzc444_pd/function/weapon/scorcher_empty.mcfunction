execute if score @s djzc444_pd.scorch_res matches 1.. run scoreboard players set @s djzc444_pd.scorch_rld 50
execute if score @s djzc444_pd.scorch_res matches 1.. run return run title @s actionbar {text:"PLAS-1 焦土 自动换弹中 (2.5s)...",color:"aqua"}
playsound minecraft:block.dispenser.fail player @s ~ ~ ~ 1 0.8
title @s actionbar {text:"PLAS-1 焦土 弹药耗尽 (0/0)",color:"red"}
