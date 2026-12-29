# PVP 和 PVE 只接管尚未消费的请求，按发起者检查整备区。宿主叶函数继续判断兵种和点位权限。
execute unless score debug djzc.option matches 1 unless entity @s[gamemode=creative] unless predicate djzc444:height_under40 run return run function djzc444_pd:pve/deny_choose
execute if score @s djzc.type_choose matches 1 run return run function djzc444:type/choose/choose_jzb
execute if score @s djzc.type_choose matches 2 run return run function djzc444:type/choose/choose_jjs
execute if score @s djzc.type_choose matches 3 run return run function djzc444:type/choose/choose_fkb
execute if score @s djzc.type_choose matches 4 run return run function djzc444:type/choose/choose_ltjd
execute if score @s djzc.type_choose matches 5 run return run function djzc444:type/choose/choose_scj
execute if score @s djzc.type_choose matches 6 run return run function djzc444:type/choose/choose_yqb
execute if score @s djzc.type_choose matches 7 run return run function djzc444:type/choose/choose_ggne
execute if entity @s[team=CT] if score @s djzc.type_choose matches 8 run return run function djzc444:type/choose/choose_bzb with storage djzc:map tp_ct_bzb
execute if entity @s[team=T] if score @s djzc.type_choose matches 8 run return run function djzc444:type/choose/choose_bzb with storage djzc:map tp_t_bzb
scoreboard players reset @s djzc.type_choose
tellraw @s {text:"请先选择阵营，再选择板载兵。",color:"yellow"}
