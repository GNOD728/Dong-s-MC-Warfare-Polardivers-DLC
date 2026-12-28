execute if score #wave_rem djzc444_pd.pve matches ..0 run return 0
execute if score #wave_alive djzc444_pd.pve matches 1024.. run return 0
function djzc444_pd:pve/wave_spawn
scoreboard players remove #left djzc444_pd.pve_calc 1
execute if score #left djzc444_pd.pve_calc matches 1.. run function djzc444_pd:pve/batch
