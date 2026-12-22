scoreboard players reset @s djzc.tp
tag @s remove pd_editing
execute if data storage djzc:map {map_data:{name:"dz_djzc"}} run return run function djzc444_pd:drop/bounds
execute if data storage djzc:map {map_data:{name:"jc_basic"}} run return run function djzc444_pd:drop/bounds
tellraw @s {text:"当前地图没有可用的空降区。",color:"gold"}
