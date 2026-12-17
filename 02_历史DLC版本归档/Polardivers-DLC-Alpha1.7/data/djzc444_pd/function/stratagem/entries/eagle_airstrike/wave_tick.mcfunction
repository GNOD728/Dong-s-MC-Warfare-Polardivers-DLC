# 3 波连续地毯轰炸（fuse: 10→波1, 6→波2, 2→波3，0→熄灭红光柱并清除）。
execute if score @s djzc444_pd.fuse matches 10 if score @s djzc444_pd.orient matches 1 positioned ~-7 ~1 ~ run function djzc444_pd:stratagem/entries/eagle_airstrike/boom_ew
execute if score @s djzc444_pd.fuse matches 6 if score @s djzc444_pd.orient matches 1 positioned ~ ~1 ~ run function djzc444_pd:stratagem/entries/eagle_airstrike/boom_ew
execute if score @s djzc444_pd.fuse matches 2 if score @s djzc444_pd.orient matches 1 positioned ~7 ~1 ~ run function djzc444_pd:stratagem/entries/eagle_airstrike/boom_ew

execute if score @s djzc444_pd.fuse matches 10 if score @s djzc444_pd.orient matches 2 positioned ~ ~1 ~-7 run function djzc444_pd:stratagem/entries/eagle_airstrike/boom_ns
execute if score @s djzc444_pd.fuse matches 6 if score @s djzc444_pd.orient matches 2 positioned ~ ~1 ~ run function djzc444_pd:stratagem/entries/eagle_airstrike/boom_ns
execute if score @s djzc444_pd.fuse matches 2 if score @s djzc444_pd.orient matches 2 positioned ~ ~1 ~7 run function djzc444_pd:stratagem/entries/eagle_airstrike/boom_ns

scoreboard players remove @s djzc444_pd.fuse 1
execute if score @s djzc444_pd.fuse matches 1.. run function djzc444_pd:stratagem/entries/eagle_500kg/beam_tick
execute if score @s djzc444_pd.fuse matches ..0 run function djzc444_pd:stratagem/fx/beam_kill
execute if score @s djzc444_pd.fuse matches ..0 run kill @s
