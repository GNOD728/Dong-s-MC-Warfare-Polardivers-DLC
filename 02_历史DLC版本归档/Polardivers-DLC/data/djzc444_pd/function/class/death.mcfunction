scoreboard players reset @s djzc444_pd.death
tag @s remove pd_dropping
tag @s remove pd_editing
scoreboard players set @s djzc444_pd.drop_invul 0
clear @s *[minecraft:custom_data~{tags:["pd_wea_eruptor"]}]
clear @s *[minecraft:custom_data~{tags:["pd_ammo_eruptor"]}]
function djzc444_pd:stratagem/player/death
