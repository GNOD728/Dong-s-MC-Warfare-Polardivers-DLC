data modify storage djzc444_pd:stratagem combat set value {owner:0}
execute store result storage djzc444_pd:stratagem combat.owner int 1 run scoreboard players get @s djzc444_pd.owner
function djzc444_pd:stratagem/entries/orbital_napalm/pool_burn with storage djzc444_pd:stratagem combat
playsound minecraft:block.fire.ambient master @a[distance=..18] ~ ~ ~ 0.55 0.9
