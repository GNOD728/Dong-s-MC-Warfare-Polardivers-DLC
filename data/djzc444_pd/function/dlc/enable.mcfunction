scoreboard players reset @s djzc444_pd.dlc
execute if score #enabled djzc444_pd.dlc matches 1 run return 0
scoreboard players reset * djzc444_pd.rclick
scoreboard players set #enabled djzc444_pd.dlc 1
tellraw @a {text:"▌ 已切换至极地潜兵 DLC",color:"gold"}
