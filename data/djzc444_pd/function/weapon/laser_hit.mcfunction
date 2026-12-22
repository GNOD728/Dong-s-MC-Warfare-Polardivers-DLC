# 与轨道激光一致使用 minecraft:indirect_magic by @s 造成稳定直击伤害 + 借鉴 djzc191 命中/击杀反馈
tag @s add pd_fb_shooter
execute if score #las_dmg_tick djzc444_pd.calc matches 1 as @e[tag=pd_las_hit,distance=..4,sort=nearest,limit=1] at @s run function djzc444_pd:weapon/hit_feedback_pre
execute at @e[tag=pd_las_hit,distance=..4,sort=nearest,limit=1] run particle minecraft:end_rod ~ ~1 ~ 0.15 0.15 0.15 0.05 5 force
execute at @e[tag=pd_las_hit,distance=..4,sort=nearest,limit=1] run particle minecraft:flame ~ ~1 ~ 0.15 0.15 0.15 0.04 4 force
execute at @e[tag=pd_las_hit,distance=..4,sort=nearest,limit=1] run particle minecraft:dust{color:[1.0,0.92,0.15],scale:2.4} ~ ~1 ~ 0.2 0.2 0.2 0 4 force
execute if score #las_dmg_tick djzc444_pd.calc matches 1 if score #las_dmg djzc444_pd.calc matches 3 run damage @e[tag=pd_las_hit,distance=..4,sort=nearest,limit=1] 3 minecraft:indirect_magic by @s
execute if score #las_dmg_tick djzc444_pd.calc matches 1 if score #las_dmg djzc444_pd.calc matches 2 run damage @e[tag=pd_las_hit,distance=..4,sort=nearest,limit=1] 2 minecraft:indirect_magic by @s
execute if score #las_dmg_tick djzc444_pd.calc matches 2 run damage @e[tag=pd_las_hit,distance=..4,sort=nearest,limit=1] 1 minecraft:on_fire by @s
execute if score #las_dmg_tick djzc444_pd.calc matches 1 run data merge entity @e[tag=pd_las_hit,distance=..4,sort=nearest,limit=1] {Fire:60s}
execute if score #las_dmg_tick djzc444_pd.calc matches 1 as @e[tag=pd_las_hit,distance=..4,sort=nearest,limit=1] at @s run function djzc444_pd:weapon/hit_feedback_post
tag @e[tag=pd_las_hit,distance=..4] remove pd_las_hit
tag @s remove pd_fb_shooter
