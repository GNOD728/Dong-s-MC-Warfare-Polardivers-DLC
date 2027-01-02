execute store result score #pick djzc444_pd.pve_calc run random value 1..121
execute if score #pick djzc444_pd.pve_calc matches 1..58 run return run function djzc444_pd:pve/bot/trooper
execute if score #pick djzc444_pd.pve_calc matches 59..70 run return run function djzc444_pd:pve/bot/brawler
execute if score #pick djzc444_pd.pve_calc matches 71..80 run return run function djzc444_pd:pve/bot/rocket_raider
execute if score #pick djzc444_pd.pve_calc matches 81..87 run return run function djzc444_pd:pve/bot/assault_raider
execute if score #pick djzc444_pd.pve_calc matches 88..109 run return run function djzc444_pd:pve/bot/marauder
execute if score #pick djzc444_pd.pve_calc matches 110..121 run return run function djzc444_pd:pve/bot/mg_raider
