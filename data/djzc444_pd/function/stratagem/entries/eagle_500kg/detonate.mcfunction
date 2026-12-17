# 飞鹰 500kg 起爆：在 10×10×4 爆炸区域四角同步召唤 4 个大型红黄烟花火箭立刻引爆 + 54 点爆炸伤害，不分敌我。
# 先按 pid 收起红色信标柱，再结算伤害与特效。

function djzc444_pd:stratagem/fx/beam_kill

summon minecraft:firework_rocket ~-2.5 ~1 ~-2.5 {LifeTime:0,FireworksItem:{id:"minecraft:firework_rocket",count:1,components:{"minecraft:fireworks":{flight_duration:0,explosions:[{shape:"large_ball",colors:[I;16711680,16755200,16776960],fade_colors:[I;16724736,16777215],has_trail:1b,has_twinkle:1b},{shape:"burst",colors:[I;16733525,16777045],has_trail:1b}]}}}}
summon minecraft:firework_rocket ~2.5 ~1 ~-2.5 {LifeTime:0,FireworksItem:{id:"minecraft:firework_rocket",count:1,components:{"minecraft:fireworks":{flight_duration:0,explosions:[{shape:"large_ball",colors:[I;16711680,16755200,16776960],fade_colors:[I;16724736,16777215],has_trail:1b,has_twinkle:1b},{shape:"burst",colors:[I;16733525,16777045],has_trail:1b}]}}}}
summon minecraft:firework_rocket ~-2.5 ~1 ~2.5 {LifeTime:0,FireworksItem:{id:"minecraft:firework_rocket",count:1,components:{"minecraft:fireworks":{flight_duration:0,explosions:[{shape:"large_ball",colors:[I;16711680,16755200,16776960],fade_colors:[I;16724736,16777215],has_trail:1b,has_twinkle:1b},{shape:"burst",colors:[I;16733525,16777045],has_trail:1b}]}}}}
summon minecraft:firework_rocket ~2.5 ~1 ~2.5 {LifeTime:0,FireworksItem:{id:"minecraft:firework_rocket",count:1,components:{"minecraft:fireworks":{flight_duration:0,explosions:[{shape:"large_ball",colors:[I;16711680,16755200,16776960],fade_colors:[I;16724736,16777215],has_trail:1b,has_twinkle:1b},{shape:"burst",colors:[I;16733525,16777045],has_trail:1b}]}}}}

data modify storage djzc444_pd:stratagem combat set value {owner:0}
execute store result storage djzc444_pd:stratagem combat.owner int 1 run scoreboard players get @s djzc444_pd.owner
function djzc444_pd:stratagem/entries/eagle_500kg/blast with storage djzc444_pd:stratagem combat

particle minecraft:explosion_emitter ~ ~1 ~ 2 0.8 2 0 4 force
particle minecraft:firework ~ ~1.5 ~ 3.5 1.5 3.5 0.18 140 force
particle minecraft:flame ~ ~1 ~ 4 1.2 4 0.06 120 force
particle minecraft:smoke ~ ~1.5 ~ 4 1.5 4 0.1 100 force
playsound minecraft:entity.firework_rocket.blast master @a[distance=..80] ~ ~ ~ 1.4 0.75
playsound minecraft:entity.generic.explode master @a[distance=..80] ~ ~ ~ 1.2 0.65

kill @s
