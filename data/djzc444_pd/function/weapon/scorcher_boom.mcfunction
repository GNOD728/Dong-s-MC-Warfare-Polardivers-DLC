particle minecraft:explosion ~ ~ ~ 0.35 0.35 0.35 0 2 force
particle minecraft:soul_fire_flame ~ ~ ~ 0.9 0.9 0.9 0.12 24 force
playsound minecraft:entity.generic.explode master @a[distance=..32] ~ ~ ~ 0.8 1.3

# 直击伤害：7.5 点在 0~75 格内线性衰减为 0
scoreboard players set #sc_dir djzc444_pd.calc 75
scoreboard players operation #sc_dir djzc444_pd.calc -= #sc_dist djzc444_pd.calc
execute if score #sc_dir djzc444_pd.calc matches ..0 run scoreboard players set #sc_dir djzc444_pd.calc 0
execute store result storage djzc444_pd:ui dmg_ctx.val float 0.1 run scoreboard players get #sc_dir djzc444_pd.calc
execute if score #sc_hit djzc444_pd.calc matches 2 if score #sc_dir djzc444_pd.calc matches 1.. run tag @s add pd_fb_shooter
execute if score #sc_hit djzc444_pd.calc matches 2 if score #sc_dir djzc444_pd.calc matches 1.. as @e[tag=pd_scorch_hit,distance=..4,sort=nearest,limit=1] at @s run function djzc444_pd:weapon/hit_feedback_pre
execute if score #sc_hit djzc444_pd.calc matches 2 if score #sc_dir djzc444_pd.calc matches 1.. as @e[tag=pd_scorch_hit,distance=..4,sort=nearest,limit=1] run function djzc444_pd:weapon/scorcher_dmg_macro with storage djzc444_pd:ui dmg_ctx
execute if score #sc_hit djzc444_pd.calc matches 2 if score #sc_dir djzc444_pd.calc matches 1.. as @e[tag=pd_scorch_hit,distance=..4,sort=nearest,limit=1] at @s run function djzc444_pd:weapon/hit_feedback_post
tag @s remove pd_fb_shooter
tag @e[tag=pd_scorch_hit,distance=..4] remove pd_scorch_hit

# 20 点爆炸伤害（不随距离衰减，范围 2.5m）
execute as @e[tag=!pd_scorch_shooter,tag=!pd_sentry_part,type=!#djzc444_pd:ray_ignore,distance=..2.5] unless entity @s[type=player,gamemode=spectator] run damage @s 20 minecraft:explosion by @a[tag=pd_scorch_shooter,limit=1]
