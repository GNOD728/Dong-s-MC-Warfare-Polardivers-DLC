# 轨道炮弹每 tick 斜向高速下坠 (+0.75, -4.0, +0.5)，8 tick 后精准命中探测落点。
particle minecraft:flame ~ ~ ~ 0.15 0.15 0.15 0.02 6 force
particle minecraft:lava ~ ~ ~ 0.1 0.1 0.1 0.02 3 force
particle minecraft:campfire_cosy_smoke ~ ~ ~ 0.12 0.12 0.12 0.01 2 force

particle minecraft:flame ~0.25 ~-1.33 ~0.16 0.12 0.12 0.12 0.02 6 force
particle minecraft:lava ~0.25 ~-1.33 ~0.16 0.1 0.1 0.1 0.02 3 force

particle minecraft:flame ~0.5 ~-2.66 ~0.33 0.12 0.12 0.12 0.02 6 force
particle minecraft:campfire_cosy_smoke ~0.5 ~-2.66 ~0.33 0.12 0.12 0.12 0.01 2 force

tp @s ~0.75 ~-4.0 ~0.5
scoreboard players remove @s djzc444_pd.fuse 1
execute if score @s djzc444_pd.fuse matches ..0 at @s run function djzc444_pd:stratagem/entries/orbital_napalm/shell_impact
