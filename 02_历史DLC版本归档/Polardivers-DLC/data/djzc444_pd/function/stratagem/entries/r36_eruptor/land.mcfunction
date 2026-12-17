# R-36 母弹落地：短暂延迟后由 projectile/fuse 触发破片散射。
scoreboard players set @s djzc444_pd.fuse 2
particle minecraft:explosion ~ ~ ~ 0.2 0.2 0.2 0 1 force
particle minecraft:flame ~ ~ ~ 0.5 0.5 0.5 0.05 12 force
playsound minecraft:entity.firework_rocket.blast master @a[distance=..48] ~ ~ ~ 1 0.9
execute at @s run title @a[distance=..24] actionbar {text:"R-36 母弹引爆",color:"aqua"}
