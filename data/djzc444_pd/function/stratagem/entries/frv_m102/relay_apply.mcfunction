# 直接扣减主车体 Health（0.1 HP 精度）
execute store result score #f_hp djzc444_pd.calc run data get entity @s Health 10
scoreboard players operation #f_hp djzc444_pd.calc -= #hb_dmg djzc444_pd.calc
playsound minecraft:block.anvil.place master @a[distance=..32] ~ ~1.3 ~ 0.45 1.5
particle minecraft:crit ~ ~1.3 ~ 0.6 0.4 0.6 0.05 6 force
execute if score #f_hp djzc444_pd.calc matches ..0 run return run kill @s
execute store result entity @s Health float 0.1 run scoreboard players get #f_hp djzc444_pd.calc
