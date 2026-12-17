execute if score #enabled djzc444_pd.dlc matches 1 if entity @s[tag=pd_diver] run function djzc444_pd:dialog/tp_system with storage djzc:game
execute unless score #enabled djzc444_pd.dlc matches 1 run function djzc444:dialog/tp_system with storage djzc:game
execute if score #enabled djzc444_pd.dlc matches 1 unless entity @s[tag=pd_diver] run function djzc444:dialog/tp_system with storage djzc:game
#相关存储代码在time_game中运行
scoreboard players reset @s djzc.tp
scoreboard players reset @s djzc.option
#清空trigger防止BUG
