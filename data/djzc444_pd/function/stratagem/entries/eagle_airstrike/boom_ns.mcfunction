# 单波（南北横扫）：沿 X 轴纵深 12 格同步引爆 3 枚大型烟花火箭
summon minecraft:firework_rocket ~-4 ~ ~ {LifeTime:0,FireworksItem:{id:"minecraft:firework_rocket",count:1,components:{"minecraft:fireworks":{flight_duration:0,explosions:[{shape:"large_ball",colors:[I;16724736,16755200,16776960],fade_colors:[I;16711680],has_trail:1b}]}}}}
summon minecraft:firework_rocket ~ ~ ~ {LifeTime:0,FireworksItem:{id:"minecraft:firework_rocket",count:1,components:{"minecraft:fireworks":{flight_duration:0,explosions:[{shape:"large_ball",colors:[I;16711680,16755200],fade_colors:[I;16776960],has_trail:1b,has_twinkle:1b}]}}}}
summon minecraft:firework_rocket ~4 ~ ~ {LifeTime:0,FireworksItem:{id:"minecraft:firework_rocket",count:1,components:{"minecraft:fireworks":{flight_duration:0,explosions:[{shape:"large_ball",colors:[I;16724736,16755200,16776960],fade_colors:[I;16711680],has_trail:1b}]}}}}
particle minecraft:explosion_emitter ~ ~ ~ 4 0.8 1 0 3 force
particle minecraft:flame ~ ~ ~ 5 1 2 0.05 60 force
playsound minecraft:entity.generic.explode master @a[distance=..80] ~ ~ ~ 1.1 0.8
playsound minecraft:entity.firework_rocket.blast master @a[distance=..80] ~ ~ ~ 1.2 0.85
