# 极地潜兵飞扑效果：突进过程中赋予抗性提升 II（持续 2 秒 = 40 tick），并进入 2.5 秒（50 tick）飞扑冷却（解放者本身亦内置 2.5s 攻击蓄力冷却条）。
effect give @s minecraft:resistance 2 1 true
execute store result score #lhp djzc444_pd.calc run data get entity @s Health 1
execute if score #lhp djzc444_pd.calc matches ..4 run advancement grant @s only djzc444_pd:polardivers/im_fine
execute unless score debug djzc.option matches 1 run scoreboard players set @s djzc444_pd.dive_cd 50
execute unless score debug djzc.option matches 1 run item modify entity @s weapon.mainhand djzc444_pd:liberator_lunge_off
execute unless score debug djzc.option matches 1 run tag @s add pd_dive_locked
particle minecraft:cloud ~ ~0.2 ~ 0.35 0.1 0.35 0.08 10 force
playsound minecraft:entity.player.attack.sweep player @a[distance=..24] ~ ~ ~ 0.7 1.3
