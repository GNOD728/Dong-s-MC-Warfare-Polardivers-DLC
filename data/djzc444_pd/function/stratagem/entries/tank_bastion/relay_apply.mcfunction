# 直接扣减主车体 Health（0.1 HP 精度），彻底规避 AbstractHorse 受击受惊停滞
execute store result score #b_hp djzc444_pd.calc run data get entity @s Health 10
scoreboard players operation #b_hp djzc444_pd.calc -= #hb_dmg djzc444_pd.calc
playsound minecraft:block.anvil.place master @a[distance=..32] ~ ~1.5 ~ 0.45 1.4
particle minecraft:crit ~ ~1.6 ~ 0.8 0.5 0.8 0.05 8 force
execute if score #b_hp djzc444_pd.calc matches ..0 run return run kill @s
execute store result entity @s Health float 0.1 run scoreboard players get #b_hp djzc444_pd.calc
