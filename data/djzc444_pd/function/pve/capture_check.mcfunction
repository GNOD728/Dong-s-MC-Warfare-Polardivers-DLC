$execute unless entity @e[tag=pd_pve_mob,tag=!pd_bot_air,team=T,x=$(x),y=$(y),z=$(z),dx=$(dx),dy=$(dy),dz=$(dz)] run return 0
$execute as @e[tag=pd_pve_mob,tag=!pd_bot_air,team=T,x=$(x),y=$(y),z=$(z),dx=$(dx),dy=$(dy),dz=$(dz),limit=4] run scoreboard players remove T_$(NAME) djzc.point 2
$bossbar set djzc_point:$(name) visible true
$bossbar set djzc_point:$(name) players @a
$execute store result bossbar djzc_point:$(name) value run scoreboard players get T_S$(NAME) djzc.point
$execute if score T_S$(NAME) djzc.point matches ..15 run bossbar set djzc_point:$(name) color red
$execute if score T_S$(NAME) djzc.point matches 16.. run bossbar set djzc_point:$(name) color blue
$execute if score T_$(NAME) djzc.point matches ..1000 run scoreboard players remove T_S$(NAME) djzc.point 1
$execute if score T_$(NAME) djzc.point matches ..1000 run scoreboard players set T_$(NAME) djzc.point 1040
$execute if score T_S$(NAME) djzc.point matches ..0 run function djzc444:points/x_occupy_by_t with storage djzc:map $(name)_point
$execute if score T_S$(NAME) djzc.point matches ..0 run scoreboard players set T_S$(NAME) djzc.point 60
