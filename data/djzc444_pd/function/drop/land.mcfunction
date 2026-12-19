tag @s remove pd_dropping
effect give @s minecraft:resistance 1 4 true
attribute @s minecraft:fall_damage_multiplier base set 0.0
scoreboard players set @s djzc444_pd.drop_invul 20
advancement grant @s only djzc444_pd:polardivers/get_real
particle minecraft:explosion ~ ~0.2 ~ 0.5 0.1 0.5 0 3 force
particle minecraft:cloud ~ ~0.1 ~ 1 0.1 1 0.15 45 force
playsound minecraft:entity.generic.explode player @a[distance=..48] ~ ~ ~ 1 0.7
