# 鹈鹕二号机鼻高爆炮弹命中引爆（全爆炸伤害 minecraft:explosion，绝无魔法伤害）
particle minecraft:explosion ~ ~ ~ 0.5 0.5 0.5 0 2 force
particle minecraft:flame ~ ~ ~ 0.6 0.6 0.6 0.08 18 force
particle minecraft:campfire_cosy_smoke ~ ~ ~ 0.7 0.5 0.7 0.04 10 force
playsound minecraft:entity.generic.explode master @a[distance=..64] ~ ~ ~ 1.15 1.15

data modify storage djzc444_pd:stratagem combat set value {owner:0}
execute store result storage djzc444_pd:stratagem combat.owner int 1 run scoreboard players get @s djzc444_pd.owner
function djzc444_pd:stratagem/entries/ac8_autocannon/pelican_direct with storage djzc444_pd:stratagem combat
function djzc444_pd:stratagem/entries/ac8_autocannon/aphet_blast with storage djzc444_pd:stratagem combat
kill @s
