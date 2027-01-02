execute store result score #pick djzc444_pd.pve_calc run random value 1..92
execute if score #pick djzc444_pd.pve_calc matches 1..58 run return run function djzc444_pd:pve/bot/trooper
execute if score #pick djzc444_pd.pve_calc matches 59..70 run return run function djzc444_pd:pve/bot/brawler
execute if score #pick djzc444_pd.pve_calc matches 71..92 run return run function djzc444_pd:pve/bot/marauder
