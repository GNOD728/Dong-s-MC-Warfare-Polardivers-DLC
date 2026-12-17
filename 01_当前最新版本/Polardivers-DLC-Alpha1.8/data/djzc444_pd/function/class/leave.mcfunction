function djzc444_pd:class/death
tag @s remove pd_diver
clear @s *[minecraft:custom_data~{tags:["pd_liberator"]}]
clear @s *[minecraft:custom_data~{tags:["pd_stim"]}]
clear @s *[minecraft:custom_data~{tags:["pd_caller"]}]
scoreboard players reset @s djzc444_pd.armor
scoreboard players reset @s djzc444_pd.slot_r
scoreboard players reset @s djzc444_pd.slot_g
scoreboard players reset @s djzc444_pd.slot_b
scoreboard players reset @s djzc444_pd.lib_ammo
