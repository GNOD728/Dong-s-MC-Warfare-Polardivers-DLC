# R-36 爆心：4 格内 28 点爆炸伤害（不分敌我）+ 12 枚无重力高速直射破片箭。
data modify storage djzc444_pd:stratagem combat set value {owner:0}
execute store result storage djzc444_pd:stratagem combat.owner int 1 run scoreboard players get @s djzc444_pd.owner
function djzc444_pd:stratagem/entries/r36_eruptor/blast with storage djzc444_pd:stratagem combat

particle minecraft:explosion_emitter ~ ~1 ~ 0 0 0 0 1 force
particle minecraft:firework ~ ~1 ~ 1 1 1 0.2 50 force
particle minecraft:flame ~ ~1 ~ 1 1 1 0.08 40 force
playsound minecraft:entity.firework_rocket.blast master @a[distance=..48] ~ ~ ~ 1.1 0.8
playsound minecraft:entity.generic.explode master @a[distance=..48] ~ ~ ~ 0.8 1.1

# 24 个 15° 间隔、速度 1.8 的水平方向；每枚破片随机抽一个方向，形成随机 360° 直射。
data modify storage djzc444_pd:stratagem frag_dirs set value [{vx:1.8d,vz:0.0d},{vx:1.739d,vz:0.466d},{vx:1.559d,vz:0.9d},{vx:1.273d,vz:1.273d},{vx:0.9d,vz:1.559d},{vx:0.466d,vz:1.739d},{vx:0.0d,vz:1.8d},{vx:-0.466d,vz:1.739d},{vx:-0.9d,vz:1.559d},{vx:-1.273d,vz:1.273d},{vx:-1.559d,vz:0.9d},{vx:-1.739d,vz:0.466d},{vx:-1.8d,vz:0.0d},{vx:-1.739d,vz:-0.466d},{vx:-1.559d,vz:-0.9d},{vx:-1.273d,vz:-1.273d},{vx:-0.9d,vz:-1.559d},{vx:-0.466d,vz:-1.739d},{vx:0.0d,vz:-1.8d},{vx:0.466d,vz:-1.739d},{vx:0.9d,vz:-1.559d},{vx:1.273d,vz:-1.273d},{vx:1.559d,vz:-0.9d},{vx:1.739d,vz:-0.466d}]
scoreboard players set #frag djzc444_pd.const 12
kill @e[tag=pd_r36_frag_new]
function djzc444_pd:stratagem/entries/r36_eruptor/frag

kill @s
