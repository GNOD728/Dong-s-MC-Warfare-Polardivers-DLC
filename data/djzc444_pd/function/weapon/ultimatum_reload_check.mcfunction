execute if score @s djzc444_pd.ult_res matches 1.. run scoreboard players remove @s djzc444_pd.ult_res 1
execute if score @s djzc444_pd.ult_cd matches 0 if score @s djzc444_pd.ult_mag matches 0 if score @s djzc444_pd.ult_res matches 0.. run scoreboard players set @s djzc444_pd.ult_mag 1
execute if score @s djzc444_pd.ult_mag matches 1 run return run title @s actionbar {text:"[GP-20 最后通牒] 已装填 (1/0)",color:"yellow"}
playsound minecraft:block.dispenser.fail player @s ~ ~ ~ 1 0.7
title @s actionbar {text:"[GP-20 最后通牒] 弹药耗尽 (0/0)",color:"red"}
