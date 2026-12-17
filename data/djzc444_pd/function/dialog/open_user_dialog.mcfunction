data modify storage djzc:game pd_status set value "原版"
data modify storage djzc:game pd_color set value "gray"
execute if score #enabled djzc444_pd.dlc matches 1 run data modify storage djzc:game pd_status set value "已启用"
execute if score #enabled djzc444_pd.dlc matches 1 run data modify storage djzc:game pd_color set value "gold"
function djzc444_pd:dialog/userbook with storage djzc:game
scoreboard players reset @s djzc.option
scoreboard players enable @s djzc.option
