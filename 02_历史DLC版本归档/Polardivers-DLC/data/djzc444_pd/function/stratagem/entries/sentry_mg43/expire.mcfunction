# 120 秒寿命到期：清空手持物后移除，避免掉落发射器。
data merge entity @s {HandItems:[{},{}]}
particle minecraft:smoke ~ ~1 ~ 0.3 0.5 0.3 0.02 20 force
playsound minecraft:block.beacon.deactivate master @a[distance=..32] ~ ~ ~ 0.8 1.2
kill @s
