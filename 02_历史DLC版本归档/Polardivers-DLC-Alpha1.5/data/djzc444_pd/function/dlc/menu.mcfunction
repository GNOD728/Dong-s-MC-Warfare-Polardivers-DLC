scoreboard players reset @s djzc444_pd.dlc
scoreboard players enable @s djzc444_pd.dlc
data modify storage djzc444_pd:ui dlc set value {state:"原版冬战",sc:"gray",prompt:"已开启",pc:"yellow"}
execute if score #enabled djzc444_pd.dlc matches 1 run data modify storage djzc444_pd:ui dlc.state set value "极地潜兵 DLC"
execute if score #enabled djzc444_pd.dlc matches 1 run data modify storage djzc444_pd:ui dlc.sc set value "gold"
execute if entity @s[tag=pd_no_prompt] run data modify storage djzc444_pd:ui dlc.prompt set value "不再提醒"
execute if entity @s[tag=pd_no_prompt] run data modify storage djzc444_pd:ui dlc.pc set value "dark_gray"
function djzc444_pd:dlc/menu_dialog with storage djzc444_pd:ui dlc
