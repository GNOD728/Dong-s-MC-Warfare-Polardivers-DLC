# 借鉴 djzc191 apply_gunshot：活体与受击前血量预检（跳过已倒地目标，区分有甲/无甲）
scoreboard players set #fb_living djzc444_pd.calc 0
scoreboard players set #fb_pre djzc444_pd.calc 0
execute if data entity @s Health run scoreboard players set #fb_living djzc444_pd.calc 1
execute if score #fb_living djzc444_pd.calc matches 1 store result score #fb_pre djzc444_pd.calc run data get entity @s Health 1000
scoreboard players operation @s djzc444_pd.hp_pre_hit = #fb_pre djzc444_pd.calc
