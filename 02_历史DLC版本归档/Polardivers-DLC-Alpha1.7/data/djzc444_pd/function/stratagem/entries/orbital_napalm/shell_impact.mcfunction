# 轨道凝固汽油弹触地起爆：橙红烟花爆炸 + 5 格半径 40 点爆炸伤（不分敌我）+ 生成 10 秒虚拟火海（不破坏方块）。
summon minecraft:firework_rocket ~ ~0.8 ~ {LifeTime:0,FireworksItem:{id:"minecraft:firework_rocket",count:1,components:{"minecraft:fireworks":{flight_duration:0,explosions:[{shape:"large_ball",colors:[I;16724736,16744448,16776960],fade_colors:[I;13369344,3355443],has_trail:1b,has_twinkle:1b},{shape:"burst",colors:[I;16733440,16755200],has_trail:1b}]}}}}

particle minecraft:explosion_emitter ~ ~0.8 ~ 0.6 0.4 0.6 0 1 force
particle minecraft:flame ~ ~0.6 ~ 1.8 0.5 1.8 0.08 45 force
particle minecraft:lava ~ ~0.5 ~ 1.6 0.4 1.6 0.06 16 force
particle minecraft:large_smoke ~ ~1.0 ~ 1.8 0.8 1.8 0.05 20 force

playsound minecraft:entity.generic.explode master @a[distance=..80] ~ ~ ~ 1.15 0.72
playsound minecraft:item.firecharge.use master @a[distance=..64] ~ ~ ~ 1.0 0.7

data modify storage djzc444_pd:stratagem combat set value {owner:0}
execute store result storage djzc444_pd:stratagem combat.owner int 1 run scoreboard players get @s djzc444_pd.owner
function djzc444_pd:stratagem/entries/orbital_napalm/shell_blast with storage djzc444_pd:stratagem combat

kill @e[tag=pd_napalm_pool_new]
summon minecraft:marker ~ ~ ~ {Tags:["pd_napalm_pool","pd_napalm_pool_new"]}
scoreboard players operation @e[type=marker,tag=pd_napalm_pool_new,limit=1] djzc444_pd.owner = @s djzc444_pd.owner
scoreboard players set @e[type=marker,tag=pd_napalm_pool_new,limit=1] djzc444_pd.life 200
tag @e[tag=pd_napalm_pool_new] remove pd_napalm_pool_new

kill @s
