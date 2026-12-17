# 机炮烟花火箭起爆：召唤即爆烟花火箭 + 3 格半径 30 点爆炸伤害。
summon minecraft:firework_rocket ~ ~ ~ {LifeTime:0,FireworksItem:{id:"minecraft:firework_rocket",count:1,components:{"minecraft:fireworks":{flight_duration:0,explosions:[{shape:"burst",colors:[I;16755200,16776960,16724736],fade_colors:[I;16733440],has_trail:1b}]}}}}
particle minecraft:explosion ~ ~ ~ 0.25 0.25 0.25 0 1 force
particle minecraft:flame ~ ~ ~ 0.6 0.6 0.6 0.06 16 force
playsound minecraft:entity.firework_rocket.blast master @a[distance=..56] ~ ~ ~ 1.0 0.85

data modify storage djzc444_pd:stratagem combat set value {owner:0}
execute store result storage djzc444_pd:stratagem combat.owner int 1 run scoreboard players get @s djzc444_pd.owner
function djzc444_pd:stratagem/entries/mech_emancipator/ac_blast with storage djzc444_pd:stratagem combat

kill @s
