# 每 tick：按 pid 找到仍在飞行的原版投掷物，把独立 marker 同步到它的真实坐标。
# marker 绝不骑乘投掷物，因此雪球/烟花的原版抛物线完全不受影响。
execute if score @s djzc444_pd.kind matches 1..2 run function djzc444_pd:stratagem/projectile/follow_snowball
execute if score @s djzc444_pd.kind matches 3 run function djzc444_pd:stratagem/projectile/follow_firework

# 仍在飞行时的拖尾。
execute if score @s djzc444_pd.landed matches 0 if score @s djzc444_pd.kind matches 1 run particle minecraft:dust{color:[1.0,0.15,0.05],scale:1.1} ~ ~ ~ 0.08 0.08 0.08 0 2 force
execute if score @s djzc444_pd.landed matches 0 if score @s djzc444_pd.kind matches 2 run particle minecraft:dust{color:[0.1,1.0,0.2],scale:1.1} ~ ~ ~ 0.08 0.08 0.08 0 2 force
execute if score @s djzc444_pd.landed matches 0 if score @s djzc444_pd.kind matches 3 run particle minecraft:end_rod ~ ~ ~ 0.04 0.04 0.04 0.02 2 force
