# 借鉴 djzc191 击杀确认音（受击前存活、受击后血量归零）
scoreboard players set #fb_post djzc444_pd.calc 0
execute if data entity @s Health store result score #fb_post djzc444_pd.calc run data get entity @s Health 100
execute if score @s djzc444_pd.hp_pre_hit matches 1.. if score #fb_post djzc444_pd.calc matches ..0 as @a[tag=pd_fb_shooter,limit=1] at @s run playsound minecraft:entity.experience_orb.pickup player @s ~ ~ ~ 0.85 1.25
execute if score @s djzc444_pd.hp_pre_hit matches 1.. if score #fb_post djzc444_pd.calc matches ..0 as @a[tag=pd_fb_shooter,limit=1] at @s run playsound minecraft:entity.experience_orb.pickup player @s ~ ~ ~ 0.55 1.65
scoreboard players reset @s djzc444_pd.hp_pre_hit
