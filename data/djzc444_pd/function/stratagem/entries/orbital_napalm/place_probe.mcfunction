# 宏函数：在 ~$(dx) ~25 ~$(dz) 生成地表探针并立即向下探测真实落点高度。
kill @e[tag=pd_napalm_probe]
$summon minecraft:marker ~$(dx) ~25 ~$(dz) {Tags:["pd_napalm_probe"]}
scoreboard players operation @e[type=marker,tag=pd_napalm_probe,limit=1] djzc444_pd.owner = @s djzc444_pd.owner
scoreboard players set @e[type=marker,tag=pd_napalm_probe,limit=1] djzc444_pd.life 45
execute as @e[type=marker,tag=pd_napalm_probe,limit=1] at @s run function djzc444_pd:stratagem/entries/orbital_napalm/find_ground
