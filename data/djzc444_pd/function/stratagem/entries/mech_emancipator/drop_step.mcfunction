# 机甲垂直受控下降 1 步（每 tick 垂直下降 0.5 格，无任何水平位移，触地或满 10 tick 立即着陆）
execute unless block ~ ~-0.5 ~ #djzc444_pd:ray_pass run return run function djzc444_pd:stratagem/entries/mech_emancipator/touchdown
tp @s ~ ~-0.5 ~ 0 0
scoreboard players remove @s djzc444_pd.fuse 1
execute if score @s djzc444_pd.fuse matches ..0 at @s run function djzc444_pd:stratagem/entries/mech_emancipator/touchdown
