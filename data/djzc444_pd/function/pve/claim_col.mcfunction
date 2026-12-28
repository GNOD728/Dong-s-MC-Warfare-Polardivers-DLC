execute store result storage djzc444_pd:pve cell.z int 1 run scoreboard players get #z djzc444_pd.pve_calc
function djzc444_pd:pve/claim_cell with storage djzc444_pd:pve cell
scoreboard players add #z djzc444_pd.pve_calc 16
execute if score #z djzc444_pd.pve_calc <= #end djzc444_pd.pve_calc run function djzc444_pd:pve/claim_col
