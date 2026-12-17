# 双层自适应挂载：即使存档中冬战本体排在本 DLC 之后导致 data/djzc444/* 被覆盖，
# djzc444_pd:tick 也会先于 djzc444:tick 接管成员用书、管理用书、选兵与高空空降入口。
execute as @a[scores={djzc.r_click7=1..},predicate=djzc444:select_userbook] at @s run function djzc444_pd:dialog/open_user_dialog
execute as @a[scores={djzc.r_click7=1..},predicate=djzc444:select_opbook] at @s run function djzc444_pd:dialog/open_op_dialog
scoreboard players reset @a[scores={djzc.r_click7=1..},predicate=djzc444:select_userbook] djzc.r_click7
scoreboard players reset @a[scores={djzc.r_click7=1..},predicate=djzc444:select_opbook] djzc.r_click7
execute as @a[scores={djzc.option=11}] at @s run function djzc444_pd:dialog/open_choose_dialog
execute as @a[scores={djzc.option=15}] at @s run function djzc444_pd:dialog/open_user_dialog
execute as @a[scores={djzc.option=16}] at @s run function djzc444_pd:dialog/open_tp_dialog
execute if score #enabled djzc444_pd.dlc matches 1 if score debug djzc.option matches 0 as @a[predicate=djzc444:height_under40,scores={djzc.type_choose=1..8}] run tag @s remove pd_editing
execute if score #enabled djzc444_pd.dlc matches 1 if score debug djzc.option matches 1 as @a[scores={djzc.type_choose=1..8}] run tag @s remove pd_editing
execute if score #enabled djzc444_pd.dlc matches 1 if score debug djzc.option matches 0 as @a[predicate=djzc444:height_under40,scores={djzc.type_choose=9}] at @s run function djzc444_pd:class/open_loadout
execute if score #enabled djzc444_pd.dlc matches 1 if score debug djzc.option matches 1 as @a[scores={djzc.type_choose=9}] at @s run function djzc444_pd:class/open_loadout
execute if score #enabled djzc444_pd.dlc matches 1 if score debug djzc.option matches 0 as @a[tag=pd_diver,predicate=djzc444:height_under40,scores={djzc.tp=21}] at @s run function djzc444_pd:drop/random_drop
execute if score #enabled djzc444_pd.dlc matches 1 if score debug djzc.option matches 1 as @a[tag=pd_diver,scores={djzc.tp=21}] at @s run function djzc444_pd:drop/random_drop
