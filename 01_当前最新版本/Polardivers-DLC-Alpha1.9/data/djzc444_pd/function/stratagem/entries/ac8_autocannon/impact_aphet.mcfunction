# 穿甲高爆 (APHET) 起爆：单点穿盾直击（30 伤 / 下界合金甲·炮台·机甲 50 伤）+ 紧凑 2.5 格 25 爆炸伤（友伤+自伤开启）。
summon minecraft:firework_rocket ~ ~ ~ {LifeTime:0,FireworksItem:{id:"minecraft:firework_rocket",count:1,components:{"minecraft:fireworks":{flight_duration:0,explosions:[{shape:"small_ball",colors:[I;16744448,16776960,16724736],fade_colors:[I;13369344],has_trail:1b}]}}}}
particle minecraft:explosion ~ ~ ~ 0.25 0.25 0.25 0 2 force
particle minecraft:flame ~ ~ ~ 0.5 0.5 0.5 0.06 18 force
playsound minecraft:entity.firework_rocket.blast master @a[distance=..64] ~ ~ ~ 1.0 0.8

data modify storage djzc444_pd:stratagem combat set value {owner:0}
execute store result storage djzc444_pd:stratagem combat.owner int 1 run scoreboard players get @s djzc444_pd.owner
function djzc444_pd:stratagem/entries/ac8_autocannon/aphet_direct with storage djzc444_pd:stratagem combat
function djzc444_pd:stratagem/entries/ac8_autocannon/aphet_blast with storage djzc444_pd:stratagem combat

kill @s
