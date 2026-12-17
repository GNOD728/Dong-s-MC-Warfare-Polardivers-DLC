# 矛枪落点爆发：清除箭矢，对落点近身目标结算重甲穿盾追加伤 + 1.5s 缓慢 IV 硬直，并在落点爆发 6 秒半径 4.5 格浓毒雾气！
kill @e[tag=pd_live]

particle minecraft:dust{color:[0.25,1.0,0.4],scale:2.5} ~ ~0.6 ~ 1.4 0.6 1.4 0 40 force
particle minecraft:item{item:{id:"minecraft:lime_stained_glass",count:1}} ~ ~0.5 ~ 0.6 0.4 0.6 0.12 20 force
playsound minecraft:entity.splash_potion.break master @a[distance=..48] ~ ~ ~ 1.0 0.75
playsound minecraft:entity.arrow.hit master @a[distance=..32] ~ ~ ~ 0.9 0.85

data modify storage djzc444_pd:stratagem combat set value {owner:0}
execute store result storage djzc444_pd:stratagem combat.owner int 1 run scoreboard players get @s djzc444_pd.owner
function djzc444_pd:stratagem/entries/speargun/hit with storage djzc444_pd:stratagem combat

kill @e[tag=pd_gas_cloud_new]
summon minecraft:marker ~ ~ ~ {Tags:["pd_gas_cloud","pd_gas_cloud_new"]}
scoreboard players operation @e[type=marker,tag=pd_gas_cloud_new,limit=1] djzc444_pd.owner = @s djzc444_pd.owner
scoreboard players set @e[type=marker,tag=pd_gas_cloud_new,limit=1] djzc444_pd.kind 2
scoreboard players set @e[type=marker,tag=pd_gas_cloud_new,limit=1] djzc444_pd.life 120
tag @e[type=marker,tag=pd_gas_cloud_new] remove pd_gas_cloud_new

kill @s
