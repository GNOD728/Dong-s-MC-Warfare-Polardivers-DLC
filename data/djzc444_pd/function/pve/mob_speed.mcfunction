attribute @s minecraft:step_height base set 1.05
attribute @s minecraft:movement_speed base set 0.43
execute if entity @s[type=vindicator] run attribute @s minecraft:movement_speed base set 0.49
execute if entity @s[type=ravager] run attribute @s minecraft:step_height base set 1.2
execute if entity @s[type=ravager] run attribute @s minecraft:movement_speed base set 0.41
execute if entity @s[tag=pd_pve_capper] run attribute @s minecraft:follow_range base set 18
execute if entity @s[tag=pd_pve_hunter] run attribute @s minecraft:follow_range base set 32
execute if entity @s[type=pillager] store result score @s djzc444_pd.pve_fire run random value 1..5
