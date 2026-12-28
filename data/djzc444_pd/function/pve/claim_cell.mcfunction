$execute store success score #added djzc444_pd.pve_calc run forceload add $(x) $(z)
execute if score #added djzc444_pd.pve_calc matches 1 run data modify storage djzc444_pd:pve chunks append from storage djzc444_pd:pve cell
