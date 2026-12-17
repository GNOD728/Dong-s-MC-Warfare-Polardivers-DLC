# 直接扣减机甲主体 Health（0.1 HP 精度），避免有人驾驶时马匹受惊直立冻结
execute store result score #m_hp djzc444_pd.calc run data get entity @s Health 10
scoreboard players operation #m_hp djzc444_pd.calc -= #hb_dmg djzc444_pd.calc
playsound minecraft:block.anvil.place master @a[distance=..32] ~ ~1.8 ~ 0.45 1.35
particle minecraft:crit ~ ~1.8 ~ 0.6 0.5 0.6 0.05 6 force
execute if score #m_hp djzc444_pd.calc matches ..0 run return run kill @s
execute store result entity @s Health float 0.1 run scoreboard players get #m_hp djzc444_pd.calc
