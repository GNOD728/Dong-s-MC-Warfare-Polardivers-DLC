# 飞鹰 500kg 起爆：6×6×4 范围、60 点爆炸伤害、不分敌我。
data modify storage djzc444_pd:stratagem combat set value {owner:0}
execute store result storage djzc444_pd:stratagem combat.owner int 1 run scoreboard players get @s djzc444_pd.owner
function djzc444_pd:stratagem/entries/eagle_500kg/blast with storage djzc444_pd:stratagem combat

particle minecraft:explosion_emitter ~ ~1 ~ 0 0 0 0 1 force
particle minecraft:firework ~ ~1 ~ 1.4 1.2 1.4 0.15 80 force
particle minecraft:flame ~ ~1 ~ 2 1 2 0.05 60 force
particle minecraft:smoke ~ ~1 ~ 2 1 2 0.1 50 force
playsound minecraft:entity.firework_rocket.blast master @a[distance=..64] ~ ~ ~ 1.2 0.8
playsound minecraft:entity.generic.explode master @a[distance=..64] ~ ~ ~ 1 0.7

kill @e[type=block_display,tag=pd_beam,distance=..4]
kill @s
