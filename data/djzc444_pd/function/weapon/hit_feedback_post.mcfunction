# 借鉴 djzc191 apply_gunshot：差异化有甲/无甲受击视听反馈 + 击杀确认双音阶
scoreboard players set #fb_is_armor djzc444_pd.calc 0
execute if entity @s[predicate=djzc444_pd:wearing_netherite] run scoreboard players set #fb_is_armor djzc444_pd.calc 1
execute if entity @s[tag=pd_mech_part] run scoreboard players set #fb_is_armor djzc444_pd.calc 1
execute if entity @s[tag=pd_bastion_part] run scoreboard players set #fb_is_armor djzc444_pd.calc 1
execute if entity @s[tag=pd_sentry] run scoreboard players set #fb_is_armor djzc444_pd.calc 1

execute if score #fb_is_armor djzc444_pd.calc matches 0 run particle minecraft:dust{color:[0.85,0.08,0.08],scale:0.85} ~ ~1.1 ~ 0.18 0.25 0.18 0.02 6 force
execute if score #fb_is_armor djzc444_pd.calc matches 0 run particle minecraft:damage_indicator ~ ~1.1 ~ 0.15 0.2 0.15 0.05 2 force
execute if score #fb_is_armor djzc444_pd.calc matches 0 as @a[tag=pd_fb_shooter,limit=1] at @s run playsound minecraft:entity.arrow.hit_player player @s ~ ~ ~ 0.65 1.15

execute if score #fb_is_armor djzc444_pd.calc matches 1 run particle minecraft:crit ~ ~1.1 ~ 0.25 0.32 0.25 0.22 8 force
execute if score #fb_is_armor djzc444_pd.calc matches 1 as @a[tag=pd_fb_shooter,limit=1] at @s run playsound minecraft:block.anvil.place player @s ~ ~ ~ 0.40 1.65

scoreboard players set #fb_post djzc444_pd.calc 0
execute if entity @s if data entity @s Health store result score #fb_post djzc444_pd.calc run data get entity @s Health 1000
execute if score @s djzc444_pd.hp_pre_hit matches 1.. if score #fb_post djzc444_pd.calc matches ..0 as @a[tag=pd_fb_shooter,limit=1] at @s run playsound minecraft:entity.experience_orb.pickup player @s ~ ~ ~ 0.90 1.0
execute if score @s djzc444_pd.hp_pre_hit matches 1.. if score #fb_post djzc444_pd.calc matches ..0 as @a[tag=pd_fb_shooter,limit=1] at @s run playsound minecraft:entity.experience_orb.pickup player @s ~ ~ ~ 0.65 1.18
scoreboard players reset @s djzc444_pd.hp_pre_hit
