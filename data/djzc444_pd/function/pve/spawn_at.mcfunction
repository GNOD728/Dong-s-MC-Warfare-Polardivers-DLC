$execute positioned $(x) $(y) $(z) unless loaded ~ ~ ~ run return 0
scoreboard players set #spawn_ok djzc444_pd.pve_calc 0
$execute if data storage djzc444_pd:pve cur_sp{exit:1b} positioned $(x) $(y) $(z) positioned ~1 ~2 ~5 if loaded ~ ~ ~ run function djzc444_pd:pve/mob_spawn
$execute unless data storage djzc444_pd:pve cur_sp{exit:1b} positioned $(x) $(y) $(z) run function djzc444_pd:pve/mob_spawn
execute if score #spawn_ok djzc444_pd.pve_calc matches 1 run scoreboard players add #wave_alive djzc444_pd.pve 1
