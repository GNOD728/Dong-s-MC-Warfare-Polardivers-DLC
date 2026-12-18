# 鹈鹕一号原地垂直降落空投（fuse: 105..67 原地垂直降高至 y+8.5 | 66..47 原地悬停并在 55 离地 5 格垂直投放 | 46..1 原地垂直拉升离场）
scoreboard players operation #cur_pid djzc444_pd.pid = @s djzc444_pd.pid

# Phase 1: 原地垂直下降（39 tick × -0.5 = -19.5 → 精准悬停于信标正上方 y+8.5）
execute if score @s djzc444_pd.fuse matches 67..105 run tp @s ~ ~-0.5 ~ 0 0

# Phase 2: 原地悬停 + 下洗雪尘
execute if score @s djzc444_pd.fuse matches 47..66 run particle minecraft:cloud ~ ~-7.8 ~ 3.2 0.35 3.2 0.1 24 force
execute if score @s djzc444_pd.fuse matches 60 run playsound minecraft:entity.firework_rocket.launch master @a[distance=..64] ~ ~ ~ 0.9 0.55

# 投放瞬间 (fuse=55)：熄灭蓝光柱 + 在信标正上方垂直投放对应重型载具（外骨骼或堡垒坦克歼击车，零水平位移）
execute if score @s djzc444_pd.fuse matches 55 run function djzc444_pd:stratagem/fx/beam_kill
execute if score @s djzc444_pd.fuse matches 55 if entity @s[tag=!pd_pelican_bastion,tag=!pd_pelican_frv] positioned ~ ~-3.5 ~ run function djzc444_pd:stratagem/entries/mech_emancipator/deploy_mech
execute if score @s djzc444_pd.fuse matches 55 if entity @s[tag=pd_pelican_bastion] positioned ~ ~-2.5 ~ run function djzc444_pd:stratagem/entries/tank_bastion/deploy_bastion
execute if score @s djzc444_pd.fuse matches 55 if entity @s[tag=pd_pelican_frv] positioned ~ ~-3.5 ~ run function djzc444_pd:stratagem/entries/frv_m102/deploy_frv

# Phase 3: 原地垂直拉升撤离
execute if score @s djzc444_pd.fuse matches 1..46 run tp @s ~ ~0.65 ~ 0 0
execute if score @s djzc444_pd.fuse matches 46 run playsound minecraft:entity.ender_dragon.flap master @a[distance=..80] ~ ~ ~ 1.3 0.85

# 引擎尾焰粒子
execute at @s run particle minecraft:soul_fire_flame ~3.2 ~0.3 ~1.0 0.25 0.25 0.25 0.04 5 force
execute at @s run particle minecraft:soul_fire_flame ~-3.2 ~0.3 ~1.0 0.25 0.25 0.25 0.04 5 force
execute at @s run particle minecraft:soul_fire_flame ~2.5 ~0.3 ~-2.7 0.25 0.25 0.25 0.04 5 force
execute at @s run particle minecraft:soul_fire_flame ~-2.5 ~0.3 ~-2.7 0.25 0.25 0.25 0.04 5 force
execute at @s run particle minecraft:campfire_cosy_smoke ~ ~0.2 ~-3.0 1.2 0.2 0.6 0.02 4 force

# 同步 50 个鹈鹕号 block_display 部件到机身坐标
execute at @s as @e[type=block_display,tag=pd_pelican_part] if score @s djzc444_pd.pid = #cur_pid djzc444_pd.pid run tp @s ~ ~ ~ 0 0

scoreboard players remove @s djzc444_pd.fuse 1
execute if score @s djzc444_pd.fuse matches ..0 as @e[type=block_display,tag=pd_pelican_part] if score @s djzc444_pd.pid = #cur_pid djzc444_pd.pid run kill @s
execute if score @s djzc444_pd.fuse matches ..0 run kill @s
