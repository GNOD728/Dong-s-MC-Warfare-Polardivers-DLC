scoreboard players reset @s djzc444_pd.dlc
execute if score #enabled djzc444_pd.dlc matches 0 run return 0
function djzc444_pd:cleanup
execute as @a[tag=pd_diver] run function djzc444_pd:class/leave
scoreboard players set #enabled djzc444_pd.dlc 0
tellraw @a {text:"▌ 已切换至原版冬战",color:"gold"}
