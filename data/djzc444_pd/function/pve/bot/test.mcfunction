execute store result score #wave_alive djzc444_pd.pve if entity @e[tag=pd_pve_mob]
execute if score #wave_alive djzc444_pd.pve matches 1024.. run return 0
$execute at @s rotated ~ 0 positioned ^ ^ ^5 run function djzc444_pd:pve/bot/$(unit)
