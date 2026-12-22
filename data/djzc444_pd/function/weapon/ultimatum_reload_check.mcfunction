scoreboard players set #ult_rld djzc444_pd.calc 0
execute if score @s djzc444_pd.ult_res matches 1.. run scoreboard players set #ult_rld djzc444_pd.calc 1
execute if score #ult_rld djzc444_pd.calc matches 1 run scoreboard players remove @s djzc444_pd.ult_res 1
execute if score #ult_rld djzc444_pd.calc matches 1 run scoreboard players set @s djzc444_pd.ult_mag 1
execute if score #ult_rld djzc444_pd.calc matches 1 run scoreboard players set @s djzc444_pd.ult_cd 4
execute if score #ult_rld djzc444_pd.calc matches 1 run playsound minecraft:block.iron_door.close player @s ~ ~ ~ 0.9 1.2
execute if score #ult_rld djzc444_pd.calc matches 1 run return run title @s actionbar {text:"[GP-20 最后通牒] 已装填备弹 (1/0)",color:"yellow"}
playsound minecraft:block.dispenser.fail player @s ~ ~ ~ 1 0.7
title @s actionbar {text:"[GP-20 最后通牒] 弹药耗尽 (0/0)",color:"red"}
