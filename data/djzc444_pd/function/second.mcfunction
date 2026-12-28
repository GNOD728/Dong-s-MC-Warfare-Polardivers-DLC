execute as @e[type=husk,tag=pd_dummy] run function djzc444_pd:dummy/sync_team
execute if score #enabled djzc444_pd.dlc matches 1 run function djzc444_pd:stratagem/second
execute if score #enabled djzc444_pd.pve matches 1 run function djzc444_pd:pve/second
