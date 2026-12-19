# 若重甲受击目标被击杀（Health <= 0），授予「碉堡克星」
execute store result score #bb_hp djzc444_pd.calc run data get entity @s Health 10
execute if score #bb_hp djzc444_pd.calc matches ..0 run tag @s add pd_bb_killed
