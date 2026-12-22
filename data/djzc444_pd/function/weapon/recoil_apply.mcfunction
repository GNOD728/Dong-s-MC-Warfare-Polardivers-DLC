# Alpha 2.1 后坐力系统（参考 djzc191 防眩晕/防浮空击退手感）
# 参数：#rc_lvl djzc444_pd.calc
#   1=标准 (解放者/焦土/矛枪) -> 仅柔和视角微抬，不叠加冬战重型水平击退（避免 630RPM 跳跃被推飞）
#   3=重型 (反器材/爆裂铳)     -> 视角微抬 + 冬战水平后推（仅地面触发）
#   4=重炮 (机炮)              -> 视角微抬 + 冬战水平后推
#   5=激光微颤 (长柄镰)        -> 极轻视角微颤
scoreboard players add @s djzc444_pd.parity 0
execute if score @s djzc444_pd.parity matches 0 run scoreboard players set #rc_par djzc444_pd.calc 0
execute if score @s djzc444_pd.parity matches 1 run scoreboard players set #rc_par djzc444_pd.calc 1
execute if score #rc_par djzc444_pd.calc matches 0 run scoreboard players set @s djzc444_pd.parity 1
execute if score #rc_par djzc444_pd.calc matches 1 run scoreboard players set @s djzc444_pd.parity 0

# 仅重型武器（3/4）且在地面时触发冬战原生水平冲量，并挂 6 tick 防误触飞扑保护
execute if score #rc_lvl djzc444_pd.calc matches 3..4 if predicate djzc444_pd:on_ground run tag @s add djzc.recoil_fire
execute if score #rc_lvl djzc444_pd.calc matches 3..4 run scoreboard players set @s djzc444_pd.recoil_guard 6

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
