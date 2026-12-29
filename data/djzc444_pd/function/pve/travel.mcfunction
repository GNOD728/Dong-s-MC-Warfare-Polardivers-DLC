# PVP 和 PVE 只接管尚未消费的请求，按发起者检查整备区。宿主叶函数继续判断兵种和点位权限。
execute unless score debug djzc.option matches 1 unless entity @s[gamemode=creative] unless predicate djzc444:height_under40 run return run function djzc444_pd:pve/deny_travel
execute unless entity @s[team=CT] unless entity @s[team=T] run tellraw @s {text:"请先选择阵营，再使用传送系统。",color:"yellow"}
execute unless entity @s[team=CT] unless entity @s[team=T] run return run scoreboard players reset @s djzc.tp
tag @s remove pd_editing
execute if score @s djzc.tp matches 1..2 run return run function djzc444_pd:pve/teammate
execute if score @s djzc.tp matches 3 run return run function djzc444:tp/tp_a with storage djzc:map tp_a
execute if score @s djzc.tp matches 4 run return run function djzc444:tp/tp_b with storage djzc:map tp_b
execute if score @s djzc.tp matches 5 run return run function djzc444:tp/tp_c with storage djzc:map tp_c
execute if score @s djzc.tp matches 6 run return run function djzc444:tp/tp_c1 with storage djzc:map tp_c1
execute if score @s djzc.tp matches 7 run return run function djzc444:tp/tp_c2 with storage djzc:map tp_c2
execute if score @s djzc.tp matches 8 run return run function djzc444:tp/tp_c3 with storage djzc:map tp_c3
execute if score @s djzc.tp matches 9 run return run function djzc444:tp/tp_d with storage djzc:map tp_d
execute if score @s djzc.tp matches 10 run return run function djzc444:tp/tp_d1 with storage djzc:map tp_d1
execute if score @s djzc.tp matches 11 run return run function djzc444:tp/tp_d2 with storage djzc:map tp_d2
execute if score @s djzc.tp matches 12 run return run function djzc444:tp/tp_d3 with storage djzc:map tp_d3
execute if score @s djzc.tp matches 13 run return run function djzc444:tp/tp_ct1 with storage djzc:map tp_ct1
execute if score @s djzc.tp matches 14 run return run function djzc444:tp/tp_ct2 with storage djzc:map tp_ct2
execute if score @s djzc.tp matches 15 run return run function djzc444:tp/tp_t1 with storage djzc:map tp_t1
execute if score @s djzc.tp matches 16 run return run function djzc444:tp/tp_t2 with storage djzc:map tp_t2
execute if score @s djzc.tp matches 17 run return run function djzc444:tp/tp_af1 with storage djzc:map tp_af1
execute if score @s djzc.tp matches 18 run return run function djzc444:tp/tp_af2 with storage djzc:map tp_af2
execute if score @s djzc.tp matches 19 run return run function djzc444:tp/tp_af3 with storage djzc:map tp_af3
execute if score @s djzc.tp matches 20 run return run function djzc444:tp/tp_af4 with storage djzc:map tp_af4
