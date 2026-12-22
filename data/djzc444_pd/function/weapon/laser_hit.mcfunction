execute at @e[tag=pd_las_hit,distance=..4,sort=nearest,limit=1] run particle minecraft:end_rod ~ ~1 ~ 0.15 0.15 0.15 0.05 5 force
execute at @e[tag=pd_las_hit,distance=..4,sort=nearest,limit=1] run particle minecraft:flame ~ ~1 ~ 0.15 0.15 0.15 0.04 4 force
execute at @e[tag=pd_las_hit,distance=..4,sort=nearest,limit=1] run particle minecraft:dust{color:[1.0,0.92,0.15],scale:2.4} ~ ~1 ~ 0.2 0.2 0.2 0 4 force
execute if score #las_dmg_tick djzc444_pd.calc matches 1 if score #las_dmg djzc444_pd.calc matches 3 run damage @e[tag=pd_las_hit,distance=..4,sort=nearest,limit=1] 3 minecraft:player_attack by @a[tag=pd_las_shooter,limit=1]
execute if score #las_dmg_tick djzc444_pd.calc matches 1 if score #las_dmg djzc444_pd.calc matches 2 run damage @e[tag=pd_las_hit,distance=..4,sort=nearest,limit=1] 2 minecraft:player_attack by @a[tag=pd_las_shooter,limit=1]
execute if score #las_dmg_tick djzc444_pd.calc matches 1 run damage @e[tag=pd_las_hit,distance=..4,sort=nearest,limit=1] 1 minecraft:on_fire by @a[tag=pd_las_shooter,limit=1]
execute if score #las_dmg_tick djzc444_pd.calc matches 1 run data merge entity @e[tag=pd_las_hit,distance=..4,sort=nearest,limit=1] {Fire:60s}
tag @e[tag=pd_las_hit,distance=..4] remove pd_las_hit
