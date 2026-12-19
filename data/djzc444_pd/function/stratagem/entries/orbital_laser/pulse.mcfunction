data modify storage djzc444_pd:stratagem combat set value {owner:0}
execute store result storage djzc444_pd:stratagem combat.owner int 1 run scoreboard players get @s djzc444_pd.owner
execute at @s run function djzc444_pd:stratagem/entries/orbital_laser/blast with storage djzc444_pd:stratagem combat
