# 堡垒坦克歼击车着陆震地
tag @s remove pd_bastion_dropping
data modify entity @s Motion set value [0.0d,0.0d,0.0d]
particle minecraft:cloud ~ ~0.2 ~ 2.4 0.3 2.4 0.14 38 force
particle minecraft:explosion ~ ~0.3 ~ 1.2 0.2 1.2 0 3 force
playsound minecraft:entity.iron_golem.hurt master @a[distance=..48] ~ ~ ~ 1.2 0.45
playsound minecraft:entity.generic.explode master @a[distance=..48] ~ ~ ~ 0.85 0.6
title @a[distance=..32] actionbar {text:"✔ TD-220 堡垒坦克歼击车已着陆（3人车组 · 左键主炮/右键箭矢机枪/空格防空导弹 · 双副驾空格探头）",color:"gold"}
