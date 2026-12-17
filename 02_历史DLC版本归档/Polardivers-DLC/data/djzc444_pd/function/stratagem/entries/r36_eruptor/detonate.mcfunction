# R-36 母弹爆炸：向随机方向抛出 8 枚伤害 15 的破片箭。
particle minecraft:explosion_emitter ~ ~1 ~ 0 0 0 0 1 force
particle minecraft:firework ~ ~1 ~ 1 1 1 0.2 50 force
particle minecraft:flame ~ ~1 ~ 1 1 1 0.08 40 force
playsound minecraft:entity.firework_rocket.blast master @a[distance=..48] ~ ~ ~ 1.1 0.8
playsound minecraft:entity.generic.explode master @a[distance=..48] ~ ~ ~ 0.8 1.1

scoreboard players set #frag djzc444_pd.const 8
function djzc444_pd:stratagem/entries/r36_eruptor/frag

kill @s
