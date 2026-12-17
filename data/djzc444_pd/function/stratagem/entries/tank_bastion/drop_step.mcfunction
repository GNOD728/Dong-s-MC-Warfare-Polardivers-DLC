# 离地 6 格垂直空投下降（每 tick -0.5 格，触地立即锁定着陆，零水平漂移）
data modify entity @s NoAI set value 1b
data modify entity @s Motion set value [0.0d,0.0d,0.0d]
execute if block ~ ~-0.6 ~ #djzc444_pd:ray_pass run tp @s ~ ~-0.5 ~
scoreboard players remove @s djzc444_pd.fuse 1
execute unless block ~ ~-0.6 ~ #djzc444_pd:ray_pass run function djzc444_pd:stratagem/entries/tank_bastion/touchdown
execute if entity @s[tag=pd_bastion_dropping] if score @s djzc444_pd.fuse matches ..0 run function djzc444_pd:stratagem/entries/tank_bastion/touchdown
