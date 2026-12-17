scoreboard players reset @s djzc444_pd.dlc
scoreboard players enable @s djzc444_pd.dlc
execute unless score debug djzc.option matches 1 run tellraw @s [{text:"▌ 极地潜兵 ",color:"gold"},{text:"✖ 请先在「冬战管理用书」中开启 Debug 模式后再使用快速装备面板！",color:"red"}]
execute unless score debug djzc.option matches 1 run return 0
function djzc444_pd:admin/debug_gear_dialog
