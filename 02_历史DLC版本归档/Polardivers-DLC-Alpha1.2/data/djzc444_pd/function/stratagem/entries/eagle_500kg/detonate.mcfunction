# 飞鹰 500kg 起爆：真实烟花火箭立刻爆炸 + 6×6×4 范围 54 点爆炸伤害，不分敌我。
# 先按 pid 收起红色信标柱，再结算伤害与特效。

function djzc444_pd:stratagem/fx/beam_kill

summon minecraft:firework_rocket ~ ~1 ~ {LifeTime:0,FireworksItem:{id:"minecraft:firework_rocket",count:1,components:{"minecraft:fireworks":{flight_duration:0,explosions:[{shape:"large_ball",colors:[I;16711680,16755200,16776960],fade_colors:[I;16724736,16777215],has_trail:1b,has_twinkle:1b},{shape:"burst",colors:[I;16733525,16777045],has_trail:1b}]}}}}

data modify storage djzc444_pd:stratagem combat set value {owner:0}
execute store result storage djzc444_pd:stratagem combat.owner int 1 run scoreboard players get @s djzc444_pd.owner
function djzc444_pd:stratagem/entries/eagle_500kg/blast with storage djzc444_pd:stratagem combat

particle minecraft:explosion_emitter ~ ~1 ~ 0 0 0 0 1 force
particle minecraft:firework ~ ~1 ~ 1.4 1.2 1.4 0.15 80 force
particle minecraft:flame ~ ~1 ~ 2 1 2 0.05 60 force
particle minecraft:smoke ~ ~1 ~ 2 1 2 0.1 50 force
playsound minecraft:entity.firework_rocket.blast master @a[distance=..64] ~ ~ ~ 1.2 0.8
playsound minecraft:entity.generic.explode master @a[distance=..64] ~ ~ ~ 1 0.7

kill @s
