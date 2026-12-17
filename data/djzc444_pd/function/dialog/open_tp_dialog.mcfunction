execute if score #enabled djzc444_pd.dlc matches 1 if entity @s[tag=pd_diver] run function djzc444_pd:dialog/tp_system with storage djzc:game
execute unless score #enabled djzc444_pd.dlc matches 1 run function djzc444:dialog/tp_system with storage djzc:game
execute if score #enabled djzc444_pd.dlc matches 1 unless entity @s[tag=pd_diver] run function djzc444:dialog/tp_system with storage djzc:game
scoreboard players reset @s djzc.tp
scoreboard players reset @s djzc.option
scoreboard players enable @s djzc.tp
scoreboard players enable @s djzc.option
