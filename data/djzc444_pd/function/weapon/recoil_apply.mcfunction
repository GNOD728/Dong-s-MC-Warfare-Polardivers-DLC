# Alpha 2.1 后坐力系统（严格对齐 djzc191 防眩晕柔和手感：轻柔 /rotate 视角微抬 + 冬战原生水平后推冲量）
# 参数：#rc_lvl djzc444_pd.calc
#   1=标准 (解放者/焦土/矛枪), 3=重型 (反器材/爆裂铳), 4=重炮 (机炮), 5=激光微颤 (长柄镰)
scoreboard players add @s djzc444_pd.parity 0
execute if score @s djzc444_pd.parity matches 0 run scoreboard players set #rc_par djzc444_pd.calc 0
execute if score @s djzc444_pd.parity matches 1 run scoreboard players set #rc_par djzc444_pd.calc 1
execute if score #rc_par djzc444_pd.calc matches 0 run scoreboard players set @s djzc444_pd.parity 1
execute if score #rc_par djzc444_pd.calc matches 1 run scoreboard players set @s djzc444_pd.parity 0

# 触发冬战原生水平反向冲量（需武器携带 djzc444:recoil:1），并挂 6 tick 防误触飞扑保护窗口
tag @s add djzc.recoil_fire
scoreboard players set @s djzc444_pd.recoil_guard 6

# 柔和防眩晕视角微抬 + 极轻微左右交替散布（开镜 pd_amr_scope 自动减半）
execute if score #rc_lvl djzc444_pd.calc matches 1 if score #rc_par djzc444_pd.calc matches 0 run rotate @s ~-0.09 ~-0.32
execute if score #rc_lvl djzc444_pd.calc matches 1 if score #rc_par djzc444_pd.calc matches 1 run rotate @s ~0.09 ~-0.32

execute if score #rc_lvl djzc444_pd.calc matches 2 if score #rc_par djzc444_pd.calc matches 0 run rotate @s ~-0.09 ~-0.32
execute if score #rc_lvl djzc444_pd.calc matches 2 if score #rc_par djzc444_pd.calc matches 1 run rotate @s ~0.09 ~-0.32

execute if score #rc_lvl djzc444_pd.calc matches 3 unless entity @s[tag=pd_amr_scope] if score #rc_par djzc444_pd.calc matches 0 run rotate @s ~-0.18 ~-0.65
execute if score #rc_lvl djzc444_pd.calc matches 3 unless entity @s[tag=pd_amr_scope] if score #rc_par djzc444_pd.calc matches 1 run rotate @s ~0.18 ~-0.65
execute if score #rc_lvl djzc444_pd.calc matches 3 if entity @s[tag=pd_amr_scope] if score #rc_par djzc444_pd.calc matches 0 run rotate @s ~-0.08 ~-0.30
execute if score #rc_lvl djzc444_pd.calc matches 3 if entity @s[tag=pd_amr_scope] if score #rc_par djzc444_pd.calc matches 1 run rotate @s ~0.08 ~-0.30

execute if score #rc_lvl djzc444_pd.calc matches 4 if score #rc_par djzc444_pd.calc matches 0 run rotate @s ~-0.26 ~-0.95
execute if score #rc_lvl djzc444_pd.calc matches 4 if score #rc_par djzc444_pd.calc matches 1 run rotate @s ~0.26 ~-0.95

execute if score #rc_lvl djzc444_pd.calc matches 5 if score #rc_par djzc444_pd.calc matches 0 run rotate @s ~-0.03 ~-0.05
execute if score #rc_lvl djzc444_pd.calc matches 5 if score #rc_par djzc444_pd.calc matches 1 run rotate @s ~0.03 ~-0.05
