scoreboard players reset @s djzc444_pd.dlc
scoreboard players enable @s djzc444_pd.dlc
data modify storage djzc444_pd:ui op_pd set value {state:"已关闭（原版冬战）",sc:"gray"}
execute if score #enabled djzc444_pd.dlc matches 1 run data modify storage djzc444_pd:ui op_pd merge value {state:"已启用（极地潜兵 DLC）",sc:"gold"}
function djzc444_pd:admin/op_panel_dialog with storage djzc444_pd:ui op_pd
