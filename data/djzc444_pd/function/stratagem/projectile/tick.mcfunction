# 每 tick：按 pid 找到仍在飞行的原版投掷物，把独立 marker 同步到它的真实坐标。
# kind: 1=飞鹰500kg, 2=哨戒机枪, 3=R-36爆裂铳, 4=飞鹰空袭, 5=火箭哨戒炮, 6=轨道凝固汽油弹, 7=解放者外骨骼, 8=毒气地雷, 9=堡垒坦克歼击车
execute if score @s djzc444_pd.kind matches 1..2 run function djzc444_pd:stratagem/projectile/follow_snowball
execute if score @s djzc444_pd.kind matches 4..14 run function djzc444_pd:stratagem/projectile/follow_snowball
execute if score @s djzc444_pd.kind matches 3 run function djzc444_pd:stratagem/projectile/follow_firework

# 仍在飞行时的拖尾。
execute if score @s djzc444_pd.landed matches 0 if score @s djzc444_pd.kind matches 1 run particle minecraft:dust{color:[1.0,0.15,0.05],scale:1.1} ~ ~ ~ 0.08 0.08 0.08 0 2 force
execute if score @s djzc444_pd.landed matches 0 if score @s djzc444_pd.kind matches 4 run particle minecraft:dust{color:[1.0,0.25,0.05],scale:1.1} ~ ~ ~ 0.08 0.08 0.08 0 2 force
execute if score @s djzc444_pd.landed matches 0 if score @s djzc444_pd.kind matches 6 run particle minecraft:dust{color:[1.0,0.2,0.02],scale:1.2} ~ ~ ~ 0.08 0.08 0.08 0 2 force
execute if score @s djzc444_pd.landed matches 0 if score @s djzc444_pd.kind matches 6 run particle minecraft:flame ~ ~ ~ 0.04 0.04 0.04 0.01 1 force
execute if score @s djzc444_pd.landed matches 0 if score @s djzc444_pd.kind matches 2 run particle minecraft:dust{color:[0.1,1.0,0.2],scale:1.1} ~ ~ ~ 0.08 0.08 0.08 0 2 force
execute if score @s djzc444_pd.landed matches 0 if score @s djzc444_pd.kind matches 5 run particle minecraft:dust{color:[0.1,1.0,0.2],scale:1.1} ~ ~ ~ 0.08 0.08 0.08 0 2 force
execute if score @s djzc444_pd.landed matches 0 if score @s djzc444_pd.kind matches 8 run particle minecraft:dust{color:[0.65,1.0,0.1],scale:1.1} ~ ~ ~ 0.08 0.08 0.08 0 2 force
execute if score @s djzc444_pd.landed matches 0 if score @s djzc444_pd.kind matches 7 run particle minecraft:dust{color:[0.15,0.75,1.0],scale:1.2} ~ ~ ~ 0.08 0.08 0.08 0 2 force
execute if score @s djzc444_pd.landed matches 0 if score @s djzc444_pd.kind matches 9 run particle minecraft:dust{color:[0.15,0.75,1.0],scale:1.2} ~ ~ ~ 0.08 0.08 0.08 0 2 force
execute if score @s djzc444_pd.landed matches 0 if score @s djzc444_pd.kind matches 10 run particle minecraft:dust{color:[0.15,0.75,1.0],scale:1.2} ~ ~ ~ 0.08 0.08 0.08 0 2 force
execute if score @s djzc444_pd.landed matches 0 if score @s djzc444_pd.kind matches 11 run particle minecraft:dust{color:[0.15,0.75,1.0],scale:1.2} ~ ~ ~ 0.08 0.08 0.08 0 2 force
execute if score @s djzc444_pd.landed matches 0 if score @s djzc444_pd.kind matches 12..13 run particle minecraft:dust{color:[1.0,0.2,0.05],scale:1.1} ~ ~ ~ 0.08 0.08 0.08 0 2 force
execute if score @s djzc444_pd.landed matches 0 if score @s djzc444_pd.kind matches 14 run particle minecraft:dust{color:[0.1,1.0,0.2],scale:1.1} ~ ~ ~ 0.08 0.08 0.08 0 2 force
execute if score @s djzc444_pd.landed matches 0 if score @s djzc444_pd.kind matches 3 run particle minecraft:end_rod ~ ~ ~ 0.04 0.04 0.04 0.02 2 force
