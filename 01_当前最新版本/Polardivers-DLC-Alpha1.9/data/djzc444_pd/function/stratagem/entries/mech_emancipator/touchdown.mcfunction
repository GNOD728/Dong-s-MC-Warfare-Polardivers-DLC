# 机甲 5 格高空释放后触地着陆结算：冲击波尘埃 + 重金属落地音效 + 恢复正常移速 + 无人时锁定 NoAI 防乱跑。
tag @s remove pd_mech_dropping
attribute @s minecraft:movement_speed base set 0.102
data modify entity @s NoAI set value 1b
particle minecraft:cloud ~ ~0.3 ~ 2.2 0.35 2.2 0.14 48 force
particle minecraft:campfire_cosy_smoke ~ ~0.4 ~ 1.6 0.25 1.6 0.05 18 force
playsound minecraft:entity.iron_golem.repair master @a[distance=..56] ~ ~ ~ 1.3 0.7
playsound minecraft:entity.generic.explode master @a[distance=..56] ~ ~ ~ 0.8 0.6
title @a[distance=..32] actionbar {text:"✔ EXO-49 解放者外骨骼已着陆 · 右键登机（左/右键双机炮 · Shift下机）",color:"gold"}
