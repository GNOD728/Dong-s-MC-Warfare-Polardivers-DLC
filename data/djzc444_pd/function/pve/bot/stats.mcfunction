scoreboard players set #cal djzc444_pd.pve_calc 100
execute if score #diff djzc444_pd.pve matches 1 run scoreboard players set #cal djzc444_pd.pve_calc 100
execute if score #diff djzc444_pd.pve matches 2 run scoreboard players set #cal djzc444_pd.pve_calc 100
execute if score #diff djzc444_pd.pve matches 3 run scoreboard players set #cal djzc444_pd.pve_calc 100
execute if score #diff djzc444_pd.pve matches 4 run scoreboard players set #cal djzc444_pd.pve_calc 100
execute if score #diff djzc444_pd.pve matches 5 run scoreboard players set #cal djzc444_pd.pve_calc 100
execute if score #diff djzc444_pd.pve matches 6 run scoreboard players set #cal djzc444_pd.pve_calc 100
execute if score #diff djzc444_pd.pve matches 7 run scoreboard players set #cal djzc444_pd.pve_calc 100
execute if score #diff djzc444_pd.pve matches 8 run scoreboard players set #cal djzc444_pd.pve_calc 100
execute if score #diff djzc444_pd.pve matches 9 run scoreboard players set #cal djzc444_pd.pve_calc 100
execute if score #diff djzc444_pd.pve matches 10 run scoreboard players set #cal djzc444_pd.pve_calc 100
execute if entity @s[tag=pd_bot_trooper] run scoreboard players set #base_hp djzc444_pd.pve_calc 17
execute if entity @s[tag=pd_bot_trooper] run attribute @s minecraft:armor base set 2
execute if entity @s[tag=pd_bot_brawler] run scoreboard players set #base_hp djzc444_pd.pve_calc 18
execute if entity @s[tag=pd_bot_brawler] run attribute @s minecraft:armor base set 2
execute if entity @s[tag=pd_bot_commissar] run scoreboard players set #base_hp djzc444_pd.pve_calc 26
execute if entity @s[tag=pd_bot_commissar] run attribute @s minecraft:armor base set 4
execute if entity @s[tag=pd_bot_rocket_raider] run scoreboard players set #base_hp djzc444_pd.pve_calc 19
execute if entity @s[tag=pd_bot_rocket_raider] run attribute @s minecraft:armor base set 2
execute if entity @s[tag=pd_bot_assault_raider] run scoreboard players set #base_hp djzc444_pd.pve_calc 18
execute if entity @s[tag=pd_bot_assault_raider] run attribute @s minecraft:armor base set 2
execute if entity @s[tag=pd_bot_marauder] run scoreboard players set #base_hp djzc444_pd.pve_calc 17
execute if entity @s[tag=pd_bot_marauder] run attribute @s minecraft:armor base set 1
execute if entity @s[tag=pd_bot_mg_raider] run scoreboard players set #base_hp djzc444_pd.pve_calc 19
execute if entity @s[tag=pd_bot_mg_raider] run attribute @s minecraft:armor base set 2
execute if entity @s[tag=pd_bot_berserker] run scoreboard players set #base_hp djzc444_pd.pve_calc 39
execute if entity @s[tag=pd_bot_berserker] run attribute @s minecraft:armor base set 4
execute if entity @s[tag=pd_bot_devastator] run scoreboard players set #base_hp djzc444_pd.pve_calc 46
execute if entity @s[tag=pd_bot_devastator] run attribute @s minecraft:armor base set 5
execute if entity @s[tag=pd_bot_rocket_devastator] run scoreboard players set #base_hp djzc444_pd.pve_calc 48
execute if entity @s[tag=pd_bot_rocket_devastator] run attribute @s minecraft:armor base set 6
execute if entity @s[tag=pd_bot_heavy_devastator] run scoreboard players set #base_hp djzc444_pd.pve_calc 64
execute if entity @s[tag=pd_bot_heavy_devastator] run attribute @s minecraft:armor base set 9
execute if entity @s[tag=pd_bot_hulk_obliterator] run scoreboard players set #base_hp djzc444_pd.pve_calc 125
execute if entity @s[tag=pd_bot_hulk_obliterator] run attribute @s minecraft:armor base set 17
execute if entity @s[tag=pd_bot_hulk_scorcher] run scoreboard players set #base_hp djzc444_pd.pve_calc 118
execute if entity @s[tag=pd_bot_hulk_scorcher] run attribute @s minecraft:armor base set 17
execute if entity @s[tag=pd_bot_hulk_bruiser] run scoreboard players set #base_hp djzc444_pd.pve_calc 130
execute if entity @s[tag=pd_bot_hulk_bruiser] run attribute @s minecraft:armor base set 17
execute if entity @s[tag=pd_bot_scout_strider] run scoreboard players set #base_hp djzc444_pd.pve_calc 52
execute if entity @s[tag=pd_bot_scout_strider] run attribute @s minecraft:armor base set 6
execute if entity @s[tag=pd_bot_reinforced_strider] run scoreboard players set #base_hp djzc444_pd.pve_calc 78
execute if entity @s[tag=pd_bot_reinforced_strider] run attribute @s minecraft:armor base set 9
execute if entity @s[tag=pd_bot_war_strider] run scoreboard players set #base_hp djzc444_pd.pve_calc 175
execute if entity @s[tag=pd_bot_war_strider] run attribute @s minecraft:armor base set 18
execute if entity @s[tag=pd_bot_annihilator_tank] run scoreboard players set #base_hp djzc444_pd.pve_calc 205
execute if entity @s[tag=pd_bot_annihilator_tank] run attribute @s minecraft:armor base set 18
execute if entity @s[tag=pd_bot_shredder_tank] run scoreboard players set #base_hp djzc444_pd.pve_calc 175
execute if entity @s[tag=pd_bot_shredder_tank] run attribute @s minecraft:armor base set 17
execute if entity @s[tag=pd_bot_barrager_tank] run scoreboard players set #base_hp djzc444_pd.pve_calc 188
execute if entity @s[tag=pd_bot_barrager_tank] run attribute @s minecraft:armor base set 17
execute if entity @s[tag=pd_bot_gunship] run scoreboard players set #base_hp djzc444_pd.pve_calc 65
execute if entity @s[tag=pd_bot_gunship] run attribute @s minecraft:armor base set 7
execute if entity @s[tag=pd_bot_dropship] run scoreboard players set #base_hp djzc444_pd.pve_calc 105
execute if entity @s[tag=pd_bot_dropship] run attribute @s minecraft:armor base set 6
execute if entity @s[tag=pd_bot_factory_strider] run scoreboard players set #base_hp djzc444_pd.pve_calc 390
execute if entity @s[tag=pd_bot_factory_strider] run attribute @s minecraft:armor base set 19
scoreboard players operation #base_hp djzc444_pd.pve_calc *= #cal djzc444_pd.pve_calc
scoreboard players operation #base_hp djzc444_pd.pve_calc /= #100 djzc444_pd.const
