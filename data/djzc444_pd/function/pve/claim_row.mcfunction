scoreboard players set #z djzc444_pd.pve_calc -912
execute if score #x djzc444_pd.pve_calc matches ..-417 run scoreboard players set #z djzc444_pd.pve_calc -848
scoreboard players set #end djzc444_pd.pve_calc -688
execute if score #x djzc444_pd.pve_calc matches -320.. run scoreboard players set #end djzc444_pd.pve_calc -752
execute if score #x djzc444_pd.pve_calc matches -224.. run scoreboard players set #end djzc444_pd.pve_calc -784
execute if score #x djzc444_pd.pve_calc matches -320..-224 run scoreboard players set #z djzc444_pd.pve_calc -944
execute if score #x djzc444_pd.pve_calc matches -176.. run scoreboard players set #z djzc444_pd.pve_calc -880
execute if score #x djzc444_pd.pve_calc matches -176.. run scoreboard players set #end djzc444_pd.pve_calc -784
execute store result storage djzc444_pd:pve cell.x int 1 run scoreboard players get #x djzc444_pd.pve_calc
function djzc444_pd:pve/claim_col
scoreboard players add #x djzc444_pd.pve_calc 16
execute if score #x djzc444_pd.pve_calc matches ..-160 run function djzc444_pd:pve/claim_row
