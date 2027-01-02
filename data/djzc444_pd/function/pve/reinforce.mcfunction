scoreboard players operation #spawn_cd djzc444_pd.pve = #spawn_interval djzc444_pd.pve
scoreboard players operation #left djzc444_pd.pve_calc = #batch djzc444_pd.pve
execute store result score #players djzc444_pd.pve_calc if entity @a[team=CT,gamemode=!spectator]
# 每四名非旁观 CT 玩家一组，零人不增援
scoreboard players operation #groups djzc444_pd.pve_calc = #players djzc444_pd.pve_calc
scoreboard players add #groups djzc444_pd.pve_calc 3
scoreboard players set #four djzc444_pd.pve_calc 4
scoreboard players operation #groups djzc444_pd.pve_calc /= #four djzc444_pd.pve_calc
scoreboard players operation #left djzc444_pd.pve_calc *= #groups djzc444_pd.pve_calc
execute if score #bots djzc444_pd.pve matches 1 run function djzc444_pd:pve/bot/budget
execute if score #left djzc444_pd.pve_calc matches 1.. run function djzc444_pd:pve/batch
