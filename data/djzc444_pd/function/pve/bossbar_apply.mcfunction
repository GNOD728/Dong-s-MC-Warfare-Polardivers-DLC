$bossbar set djzc444_pd:pve_wave name [{"text":"PVE 难度 $(diff) · 第 $(wave) 波","color":"gold","bold":true},{"text":"  ｜  存活敌军 $(alive)  ｜  本波剩余 $(rem) 秒","color":"red"}]
execute store result score #bb_val djzc444_pd.pve_calc run scoreboard players get #wave_rem djzc444_pd.pve
scoreboard players operation #bb_val djzc444_pd.pve_calc *= #100 djzc444_pd.const
execute if score #duration djzc444_pd.pve matches 1.. run scoreboard players operation #bb_val djzc444_pd.pve_calc /= #duration djzc444_pd.pve
execute if score #bb_val djzc444_pd.pve_calc matches 101.. run scoreboard players set #bb_val djzc444_pd.pve_calc 100
execute if score #bb_val djzc444_pd.pve_calc matches ..-1 run scoreboard players set #bb_val djzc444_pd.pve_calc 0
execute store result bossbar djzc444_pd:pve_wave value run scoreboard players get #bb_val djzc444_pd.pve_calc
