# 毒气云 0.5s 脉冲：施加反胃 II + 失明 + 缓慢 II（防化头盔/全套防化服会自动清除并免疫），并按 kind 结算 3.75 / 8 点魔法腐蚀伤。
effect give @e[type=!#djzc444_pd:ray_ignore,distance=..4.5] minecraft:nausea 3 1 true
effect give @e[type=!#djzc444_pd:ray_ignore,distance=..4.5] minecraft:blindness 2 0 true
effect give @e[type=!#djzc444_pd:ray_ignore,distance=..4.5] minecraft:slowness 2 1 true

data modify storage djzc444_pd:stratagem combat set value {owner:0}
execute store result storage djzc444_pd:stratagem combat.owner int 1 run scoreboard players get @s djzc444_pd.owner
execute if score @s djzc444_pd.kind matches 1 run function djzc444_pd:stratagem/entries/gas_mines/cloud_burn_mine with storage djzc444_pd:stratagem combat
execute if score @s djzc444_pd.kind matches 2 run function djzc444_pd:stratagem/entries/gas_mines/cloud_burn_spear with storage djzc444_pd:stratagem combat
