scoreboard players reset @s djzc.option
scoreboard players enable @s djzc.option
scoreboard players reset @s djzc.type_choose
scoreboard players enable @s djzc.type_choose

execute store result storage djzc:type_manage jzb int 1 run scoreboard players get jzb djzc.type
execute if score jzb djzc.type matches 0 run data modify storage djzc:type_manage jzb_color set value "red"
execute if score jzb djzc.type matches 1 run data modify storage djzc:type_manage jzb_color set value "green"
execute store result storage djzc:type_manage jjs int 1 run scoreboard players get jjs djzc.type
execute if score jjs djzc.type matches 0 run data modify storage djzc:type_manage jjs_color set value "red"
execute if score jjs djzc.type matches 1 run data modify storage djzc:type_manage jjs_color set value "green"
execute store result storage djzc:type_manage fkb int 1 run scoreboard players get fkb djzc.type
execute if score fkb djzc.type matches 0 run data modify storage djzc:type_manage fkb_color set value "red"
execute if score fkb djzc.type matches 1 run data modify storage djzc:type_manage fkb_color set value "green"
execute store result storage djzc:type_manage ltjd int 1 run scoreboard players get ltjd djzc.type
execute if score ltjd djzc.type matches 0 run data modify storage djzc:type_manage ltjd_color set value "red"
execute if score ltjd djzc.type matches 1 run data modify storage djzc:type_manage ltjd_color set value "green"
execute store result storage djzc:type_manage scj int 1 run scoreboard players get scj djzc.type
execute if score scj djzc.type matches 0 run data modify storage djzc:type_manage scj_color set value "red"
execute if score scj djzc.type matches 1 run data modify storage djzc:type_manage scj_color set value "green"
execute store result storage djzc:type_manage yqb int 1 run scoreboard players get yqb djzc.type
execute if score yqb djzc.type matches 0 run data modify storage djzc:type_manage yqb_color set value "red"
execute if score yqb djzc.type matches 1 run data modify storage djzc:type_manage yqb_color set value "green"
execute store result storage djzc:type_manage ggne int 1 run scoreboard players get ggne djzc.type
execute if score ggne djzc.type matches 0 run data modify storage djzc:type_manage ggne_color set value "red"
execute if score ggne djzc.type matches 1 run data modify storage djzc:type_manage ggne_color set value "green"
execute store result storage djzc:type_manage bzb int 1 run scoreboard players get bzb djzc.type
execute if score bzb djzc.type matches 0 run data modify storage djzc:type_manage bzb_color set value "red"
execute if score bzb djzc.type matches 1 run data modify storage djzc:type_manage bzb_color set value "green"

execute if score #enabled djzc444_pd.dlc matches 1 run function djzc444_pd:dialog/type_choose with storage djzc:type_manage
execute unless score #enabled djzc444_pd.dlc matches 1 run function djzc444:dialog/type_choose with storage djzc:type_manage
