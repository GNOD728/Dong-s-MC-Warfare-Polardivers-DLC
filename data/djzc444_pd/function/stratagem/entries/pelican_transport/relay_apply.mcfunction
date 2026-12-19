# 将中继受击箱伤害直接扣减至主体 horse（零受击停滞）
execute store result score #cur_hp djzc444_pd.calc run data get entity @s Health 10
scoreboard players operation #cur_hp djzc444_pd.calc -= #hb_dmg djzc444_pd.calc
execute if score #cur_hp djzc444_pd.calc matches ..0 run data modify entity @s Health set value 0.0f
execute if score #cur_hp djzc444_pd.calc matches ..0 run return 0
execute store result entity @s Health float 0.1 run scoreboard players get #cur_hp djzc444_pd.calc