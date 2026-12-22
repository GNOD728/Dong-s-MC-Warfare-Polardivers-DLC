particle minecraft:end_rod ~ ~ ~ 0.1 0.1 0.1 0.05 4 force
particle minecraft:flame ~ ~ ~ 0.1 0.1 0.1 0.03 3 force
execute if score #las_dmg_tick djzc444_pd.calc matches 1 if score #las_dmg djzc444_pd.calc matches 3 run damage @s 3 minecraft:player_attack by @a[tag=pd_las_shooter,limit=1]
execute if score #las_dmg_tick djzc444_pd.calc matches 1 if score #las_dmg djzc444_pd.calc matches 2 run damage @s 2 minecraft:player_attack by @a[tag=pd_las_shooter,limit=1]
execute if score #las_dmg_tick djzc444_pd.calc matches 1 run damage @s 1 minecraft:on_fire by @a[tag=pd_las_shooter,limit=1]
execute if score #las_dmg_tick djzc444_pd.calc matches 1 run data merge entity @s {Fire:60s}
