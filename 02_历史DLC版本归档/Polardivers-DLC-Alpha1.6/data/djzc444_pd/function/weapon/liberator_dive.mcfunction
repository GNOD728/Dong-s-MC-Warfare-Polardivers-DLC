# 极地潜兵飞扑效果：突进过程中赋予伤害吸收 II（持续 2 秒 = 40 tick），配烟尘与飞扑音效。
effect give @s minecraft:absorption 2 1 true
execute unless score debug djzc.option matches 1 run scoreboard players set @s djzc444_pd.dive_cd 30
particle minecraft:cloud ~ ~0.2 ~ 0.35 0.1 0.35 0.08 10 force
playsound minecraft:entity.player.attack.sweep player @a[distance=..24] ~ ~ ~ 0.7 1.3
