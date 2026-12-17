effect give @s minecraft:resistance 1 4 true
scoreboard players set @s djzc444_pd.drop_invul 20
execute if predicate djzc444_pd:on_ground run return run function djzc444_pd:drop/land
execute if block ~ ~ ~ minecraft:water run return run function djzc444_pd:drop/land
particle minecraft:flame ~ ~1.8 ~ 0.32 0.2 0.32 0.04 10 force
particle minecraft:campfire_cosy_smoke ~ ~2 ~ 0.25 0.3 0.25 0.02 4 force
