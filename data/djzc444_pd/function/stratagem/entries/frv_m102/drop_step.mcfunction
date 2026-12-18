# M-102 离地 5 格受控垂直投放（10 tick 落地）
scoreboard players remove @s djzc444_pd.fuse 1
execute if block ~ ~-0.55 ~ #djzc444_pd:ray_pass run tp @s ~ ~-0.5 ~
execute unless block ~ ~-0.55 ~ #djzc444_pd:ray_pass run scoreboard players set @s djzc444_pd.fuse 0
execute if score @s djzc444_pd.fuse matches ..0 run function djzc444_pd:stratagem/entries/frv_m102/touchdown
