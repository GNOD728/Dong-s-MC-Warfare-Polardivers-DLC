# 高射空爆 (FLAK) 起爆：经典高射炮黑烟空爆 + 半径 6 格 22 点爆炸伤（友伤+自伤）+ 16 枚 3D 球形 15 伤破片箭！
summon minecraft:firework_rocket ~ ~ ~ {LifeTime:0,FireworksItem:{id:"minecraft:firework_rocket",count:1,components:{"minecraft:fireworks":{flight_duration:0,explosions:[{shape:"large_ball",colors:[I;16777215,16766720,4473924],fade_colors:[I;2236962],has_trail:1b,has_twinkle:1b}]}}}}
particle minecraft:explosion_emitter ~ ~ ~ 0.4 0.4 0.4 0 1 force
particle minecraft:campfire_cosy_smoke ~ ~ ~ 1.4 1.4 1.4 0.04 28 force
particle minecraft:large_smoke ~ ~ ~ 1.8 1.8 1.8 0.06 24 force
playsound minecraft:entity.firework_rocket.large_blast master @a[distance=..80] ~ ~ ~ 1.2 0.7
playsound minecraft:entity.generic.explode master @a[distance=..80] ~ ~ ~ 0.9 1.1

data modify storage djzc444_pd:stratagem combat set value {owner:0}
execute store result storage djzc444_pd:stratagem combat.owner int 1 run scoreboard players get @s djzc444_pd.owner
function djzc444_pd:stratagem/entries/ac8_autocannon/flak_blast with storage djzc444_pd:stratagem combat
function djzc444_pd:stratagem/entries/ac8_autocannon/flak_shrapnel

kill @s
