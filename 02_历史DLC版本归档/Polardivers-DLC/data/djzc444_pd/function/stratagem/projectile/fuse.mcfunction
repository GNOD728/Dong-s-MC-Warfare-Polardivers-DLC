# 落地后的倒计时（飞鹰 20 tick / R-36 2 tick）。
scoreboard players remove @s djzc444_pd.fuse 1

execute if score @s djzc444_pd.kind matches 1 run particle minecraft:dust{color:[1.0,0.1,0.05],scale:1.3} ~ ~2 ~ 0.2 8 0.2 0 2 force
execute if score @s djzc444_pd.kind matches 3 run particle minecraft:end_rod ~ ~ ~ 0.1 0.2 0.1 0.03 3 force

execute if score @s djzc444_pd.fuse matches ..0 run function djzc444_pd:stratagem/projectile/detonate
