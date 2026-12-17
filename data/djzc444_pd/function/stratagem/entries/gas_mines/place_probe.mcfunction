kill @e[tag=pd_gm_probe]
$summon minecraft:marker ~$(dx) ~10 ~$(dz) {Tags:["pd_gm_probe"]}
scoreboard players operation @e[type=marker,tag=pd_gm_probe,limit=1] djzc444_pd.owner = @s djzc444_pd.owner
scoreboard players set @e[type=marker,tag=pd_gm_probe,limit=1] djzc444_pd.life 24
execute as @e[type=marker,tag=pd_gm_probe,limit=1] at @s run function djzc444_pd:stratagem/entries/gas_mines/find_ground
