scoreboard players add @s djzc444_pd.proj_age 1
# 重力下坠：每 tick vy -= 40（约 16 m/s² 抛物线）
scoreboard players remove @s djzc444_pd.proj_vy 40

execute store result storage djzc444_pd:ui proj.dx float 0.001 run scoreboard players get @s djzc444_pd.proj_vx
execute store result storage djzc444_pd:ui proj.dy float 0.001 run scoreboard players get @s djzc444_pd.proj_vy
execute store result storage djzc444_pd:ui proj.dz float 0.001 run scoreboard players get @s djzc444_pd.proj_vz
function djzc444_pd:weapon/ultimatum_step_macro with storage djzc444_pd:ui proj

particle minecraft:flame ~ ~ ~ 0.06 0.06 0.06 0.02 3 force
particle minecraft:smoke ~ ~ ~ 0.08 0.08 0.08 0.01 3 force

# 碰撞或超时（8s = 160 tick）引爆
scoreboard players set #ult_hit djzc444_pd.calc 0
execute unless block ~ ~ ~ #minecraft:replaceable run scoreboard players set #ult_hit djzc444_pd.calc 1
execute if score @s djzc444_pd.proj_age matches 3.. as @e[type=!minecraft:item,type=!minecraft:marker,type=!minecraft:armor_stand,type=!minecraft:block_display,type=!minecraft:item_display,type=!minecraft:text_display,type=!minecraft:experience_orb,type=!minecraft:area_effect_cloud,distance=..1.2,limit=1] run scoreboard players set #ult_hit djzc444_pd.calc 2
execute if score @s djzc444_pd.proj_age matches 160.. run scoreboard players set #ult_hit djzc444_pd.calc 1
execute if score #ult_hit djzc444_pd.calc matches 1.. run function djzc444_pd:weapon/ultimatum_detonate
