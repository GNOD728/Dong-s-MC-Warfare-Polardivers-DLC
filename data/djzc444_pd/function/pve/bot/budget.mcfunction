scoreboard players set #rate djzc444_pd.pve_calc 95
execute if score #diff djzc444_pd.pve matches 3..4 run scoreboard players set #rate djzc444_pd.pve_calc 87
execute if score #diff djzc444_pd.pve matches 5..6 run scoreboard players set #rate djzc444_pd.pve_calc 75
execute if score #diff djzc444_pd.pve matches 7.. run scoreboard players set #rate djzc444_pd.pve_calc 65
scoreboard players operation #left djzc444_pd.pve_calc *= #rate djzc444_pd.pve_calc
scoreboard players operation #carry djzc444_pd.pve_calc += #left djzc444_pd.pve_calc
scoreboard players operation #left djzc444_pd.pve_calc = #carry djzc444_pd.pve_calc
scoreboard players operation #left djzc444_pd.pve_calc /= #100 djzc444_pd.const
scoreboard players operation #carry djzc444_pd.pve_calc %= #100 djzc444_pd.const
