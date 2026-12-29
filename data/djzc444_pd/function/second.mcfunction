# 宿主只在 load 时绑定时间条，补齐中途加入的玩家
execute if score game djzc.gameflow matches 1 run bossbar set djzc_game:time players @a
execute as @e[type=husk,tag=pd_dummy] run function djzc444_pd:dummy/sync_team
execute if score #enabled djzc444_pd.dlc matches 1 run function djzc444_pd:stratagem/second
execute if score #enabled djzc444_pd.pve matches 1 run function djzc444_pd:pve/second
