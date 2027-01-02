# 每半秒采样，连续占领 4 秒。争夺冻结，无人进攻则回退。
$execute unless entity @e[tag=pd_pve_mob,tag=!pd_bot_air,team=T,distance=..7] if score #$(id) djzc444_pd.pve matches 1.. run scoreboard players remove #$(id) djzc444_pd.pve 1
execute unless entity @e[tag=pd_pve_mob,tag=!pd_bot_air,team=T,distance=..7] run return 0
$execute if entity @a[team=CT,gamemode=!spectator,distance=..7] run title @a[team=CT,distance=..12] actionbar {text:"$(id) 启动器争夺中 · 进度暂停",color:"yellow"}
execute if entity @a[team=CT,gamemode=!spectator,distance=..7] run return 0
$scoreboard players add #$(id) djzc444_pd.pve 1
$execute if score #$(id) djzc444_pd.pve matches 1 run tellraw @a[team=CT] {text:"⚠ $(id) 启动器遭入侵！进入 7 米内阻止启动",color:"red"}
$title @a[team=CT,distance=..32] actionbar [{text:"$(id) 启动器入侵 ",color:"red"},{score:{name:"#$(id)",objective:"djzc444_pd.pve"}},{text:" / 8",color:"gold"}]
$execute if score #$(id) djzc444_pd.pve matches 8.. run function djzc444:points/starter_x with storage djzc:map $(key)
