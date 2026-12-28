execute positioned ~-0.5 ~-0.5 ~-0.5 if entity @e[tag=pd_pve_mob,tag=!pd_pve_shooter,dx=0,dy=0,dz=0] run return 0
execute unless block ~ ~ ~ minecraft:air unless block ~ ~ ~ minecraft:cave_air run return 0
execute if entity @a[team=CT,gamemode=!spectator,gamemode=!creative,distance=..2.2] run return run function djzc444_pd:pve/choose_round
scoreboard players remove #steps djzc444_pd.pve_calc 1
execute if score #steps djzc444_pd.pve_calc matches 1.. positioned ^ ^ ^1 run function djzc444_pd:pve/trace
