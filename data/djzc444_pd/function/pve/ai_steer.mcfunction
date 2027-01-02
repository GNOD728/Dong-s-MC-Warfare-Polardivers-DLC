kill @e[type=marker,tag=pd_pve_goal]
execute if score A djzc.gameflow matches 0 run function djzc444_pd:pve/goal with storage djzc:map tp_a
execute if score B djzc.gameflow matches 0 run function djzc444_pd:pve/goal with storage djzc:map tp_b
execute if score C djzc.gameflow matches 1 run function djzc444_pd:pve/goal with storage djzc:map tp_c
execute if score D djzc.gameflow matches 1 run function djzc444_pd:pve/goal with storage djzc:map tp_d
execute if score B+ djzc.gameflow matches 1 if score C1 djzc.gameflow matches 0 run function djzc444_pd:pve/goal with storage djzc:map c1
execute if score B+ djzc.gameflow matches 1 if score C2 djzc.gameflow matches 0 run function djzc444_pd:pve/goal with storage djzc:map c2
execute if score B+ djzc.gameflow matches 1 if score C3 djzc.gameflow matches 0 run function djzc444_pd:pve/goal with storage djzc:map c3
execute if score C+ djzc.gameflow matches 1 if score D1 djzc.gameflow matches 0 run function djzc444_pd:pve/goal with storage djzc:map d1
execute if score C+ djzc.gameflow matches 1 if score D2 djzc.gameflow matches 0 run function djzc444_pd:pve/goal with storage djzc:map d2
execute if score C+ djzc.gameflow matches 1 if score D3 djzc.gameflow matches 0 run function djzc444_pd:pve/goal with storage djzc:map d3
execute as @e[type=marker,tag=pd_pve_center] at @s run function djzc444_pd:pve/flanks
execute unless score A djzc.gameflow matches 0 run function djzc444_pd:pve/rally with storage djzc:map tp_a
execute unless score B djzc.gameflow matches 0 run function djzc444_pd:pve/rally with storage djzc:map tp_b
execute if score C djzc.gameflow matches -1 run function djzc444_pd:pve/rally with storage djzc:map tp_c
execute as @e[tag=pd_pve_mob,team=T,tag=!pd_bot_air,tag=!pd_bot_giant] at @s run function djzc444_pd:pve/ai_steer_to

execute as @e[type=pillager,tag=pd_pve_mob,team=T] at @s run function djzc444_pd:pve/ranged

execute as @e[tag=pd_bot,team=T] at @s run function djzc444_pd:pve/bot/act
