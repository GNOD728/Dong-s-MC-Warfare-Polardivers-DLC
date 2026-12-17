# 极地潜兵飞扑效果：突进过程中赋予抗性提升 II（持续 2 秒 = 40 tick），并进入 4.5 秒（90 tick）飞扑冷却（非 Debug 下暂时剥离突进附魔，冷却结束后自动恢复）。
effect give @s minecraft:resistance 2 1 true
execute unless score debug djzc.option matches 1 run scoreboard players set @s djzc444_pd.dive_cd 90
execute unless score debug djzc.option matches 1 run item modify entity @s weapon.mainhand djzc444_pd:liberator_lunge_off
execute unless score debug djzc.option matches 1 run tag @s add pd_dive_locked
particle minecraft:cloud ~ ~0.2 ~ 0.35 0.1 0.35 0.08 10 force
playsound minecraft:entity.player.attack.sweep player @a[distance=..24] ~ ~ ~ 0.7 1.3
