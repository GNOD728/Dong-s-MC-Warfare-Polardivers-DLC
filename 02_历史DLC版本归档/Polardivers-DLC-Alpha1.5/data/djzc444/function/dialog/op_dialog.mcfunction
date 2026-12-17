execute store result storage djzc444:op boost int 1 run scoreboard players get boost djzc.option
execute if score boost djzc.option matches 0 run data modify storage djzc444:op boost_color set value "red"
execute if score boost djzc.option matches 1 run data modify storage djzc444:op boost_color set value "green"

execute store result storage djzc444:op debug int 1 run scoreboard players get debug djzc.option
execute if score debug djzc.option matches 0 run data modify storage djzc444:op debug_color set value "red"
execute if score debug djzc.option matches 1 run data modify storage djzc444:op debug_color set value "green"

execute store result storage djzc444:op gameflow int 1 run scoreboard players get game djzc.gameflow
execute if score game djzc.gameflow matches 0 run data modify storage djzc444:op gameflow_color set value "red"
execute if score game djzc.gameflow matches 1 run data modify storage djzc444:op gameflow_color set value "green"

execute store result storage djzc444:op harmony int 1 run scoreboard players get harmony djzc.option
execute if score harmony djzc.option matches 0 run data modify storage djzc444:op harmony_color set value "red"
execute if score harmony djzc.option matches 1 run data modify storage djzc444:op harmony_color set value "green"

execute store result storage djzc444:op missile_mode int 1 run scoreboard players get missile_mode djzc.option
execute if score missile_mode djzc.option matches 0 run data modify storage djzc444:op missile_mode_color set value "yellow"
execute if score missile_mode djzc.option matches 1 run data modify storage djzc444:op missile_mode_color set value "green"

execute store result storage djzc444:op track_type int 1 run scoreboard players get track_type djzc.option
execute if score track_type djzc.option matches 0 run data modify storage djzc444:op track_type_color set value "yellow"
execute if score track_type djzc.option matches 1 run data modify storage djzc444:op track_type_color set value "green"

data modify storage djzc444:op pd_dlc set value "关"
data modify storage djzc444:op pd_dlc_color set value "red"
execute if score #enabled djzc444_pd.dlc matches 1 run data modify storage djzc444:op pd_dlc set value "开"
execute if score #enabled djzc444_pd.dlc matches 1 run data modify storage djzc444:op pd_dlc_color set value "gold"

function djzc444_pd:dialog/op with storage djzc444:op
