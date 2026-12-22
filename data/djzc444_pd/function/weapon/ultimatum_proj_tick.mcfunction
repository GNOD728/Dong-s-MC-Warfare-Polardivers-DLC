scoreboard players add @s djzc444_pd.proj_age 1
# 重力下坠：每 tick vy -= 40（约 16 m/s² 抛物线）
scoreboard players remove @s djzc444_pd.proj_vy 40

execute store result storage djzc444_pd:ui proj.dx float 0.001 run scoreboard players get @s djzc444_pd.proj_vx
execute store result storage djzc444_pd:ui proj.dy float 0.001 run scoreboard players get @s djzc444_pd.proj_vy
execute store result storage djzc444_pd:ui proj.dz float 0.001 run scoreboard players get @s djzc444_pd.proj_vz
function djzc444_pd:weapon/ultimatum_step_macro with storage djzc444_pd:ui proj

# 同步高亮 3D 弹头模型位置
scoreboard players operation #cur_upid djzc444_pd.pid = @s djzc444_pd.pid
execute at @s as @e[type=minecraft:block_display,tag=pd_ult_vis] if score @s djzc444_pd.pid = #cur_upid djzc444_pd.pid run tp @s ~ ~ ~ 0 0

particle minecraft:flame ~ ~ ~ 0.12 0.12 0.12 0.02 6 force
particle minecraft:lava ~ ~ ~ 0.08 0.08 0.08 0 2 force
particle minecraft:large_smoke ~ ~ ~ 0.12 0.12 0.12 0.01 3 force

# 碰撞或超时（8s = 160 tick）引爆
scoreboard players set #ult_hit djzc444_pd.calc 0
execute unless block ~ ~ ~ #djzc444_pd:ray_pass run scoreboard players set #ult_hit djzc444_pd.calc 1
execute if score @s djzc444_pd.proj_age matches 3.. positioned ~-0.6 ~-0.6 ~-0.6 as @e[dx=1.2,dy=1.2,dz=1.2,tag=!pd_sentry_part,type=!#djzc444_pd:ray_ignore] unless entity @s[type=player,gamemode=spectator] run scoreboard players set #ult_hit djzc444_pd.calc 2
execute if score @s djzc444_pd.proj_age matches 160.. run scoreboard players set #ult_hit djzc444_pd.calc 1
execute if score #ult_hit djzc444_pd.calc matches 1.. run function djzc444_pd:weapon/ultimatum_detonate
