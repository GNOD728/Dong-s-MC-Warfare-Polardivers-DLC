# Alpha 2.1 后坐力系统（严格对齐 djzc191 v25 直线式枪托极低枪口上跳手感）
# 参数：#rc_lvl djzc444_pd.calc
#   1=标准 (解放者/焦土/矛枪) -> 仅柔和视角微抬，不叠加重型水平击退（避免跳跃被推飞）
#   3=重型 (反器材/爆裂铳)     -> 视角微抬 + 仅地面水平后推
#   4=重炮 (机炮)              -> 视角微抬 + 仅地面水平后推
#   5=激光微颤 (长柄镰)        -> 极轻视角微颤
scoreboard players add @s djzc444_pd.parity 0
execute if score @s djzc444_pd.parity matches 0 run scoreboard players set #rc_par djzc444_pd.calc 0
execute if score @s djzc444_pd.parity matches 1 run scoreboard players set #rc_par djzc444_pd.calc 1
execute if score #rc_par djzc444_pd.calc matches 0 run scoreboard players set @s djzc444_pd.parity 1
execute if score #rc_par djzc444_pd.calc matches 1 run scoreboard players set @s djzc444_pd.parity 0

# 仅重型武器（3/4）且在地面时触发冬战原生水平冲量，并挂 6 tick 防误触飞扑保护
execute if score #rc_lvl djzc444_pd.calc matches 3..4 if predicate djzc444_pd:on_ground run tag @s add djzc.recoil_fire
execute if score #rc_lvl djzc444_pd.calc matches 3..4 run scoreboard players set @s djzc444_pd.recoil_guard 6

# 对齐冬战 1.0.7.2-191Simulation (89a1aa3) 极低上跳直线后坐（蹲下/瞄准进一步稳态减震，防眩晕）
execute if score #rc_lvl djzc444_pd.calc matches 1 unless predicate djzc444_pd:input_sneak if score #rc_par djzc444_pd.calc matches 0 run rotate @s ~-0.05 ~-0.14
execute if score #rc_lvl djzc444_pd.calc matches 1 unless predicate djzc444_pd:input_sneak if score #rc_par djzc444_pd.calc matches 1 run rotate @s ~0.05 ~-0.14
execute if score #rc_lvl djzc444_pd.calc matches 1 if predicate djzc444_pd:input_sneak if score #rc_par djzc444_pd.calc matches 0 run rotate @s ~-0.03 ~-0.08
execute if score #rc_lvl djzc444_pd.calc matches 1 if predicate djzc444_pd:input_sneak if score #rc_par djzc444_pd.calc matches 1 run rotate @s ~0.03 ~-0.08

execute if score #rc_lvl djzc444_pd.calc matches 2 unless predicate djzc444_pd:input_sneak if score #rc_par djzc444_pd.calc matches 0 run rotate @s ~-0.05 ~-0.14
execute if score #rc_lvl djzc444_pd.calc matches 2 unless predicate djzc444_pd:input_sneak if score #rc_par djzc444_pd.calc matches 1 run rotate @s ~0.05 ~-0.14
execute if score #rc_lvl djzc444_pd.calc matches 2 if predicate djzc444_pd:input_sneak if score #rc_par djzc444_pd.calc matches 0 run rotate @s ~-0.03 ~-0.08
execute if score #rc_lvl djzc444_pd.calc matches 2 if predicate djzc444_pd:input_sneak if score #rc_par djzc444_pd.calc matches 1 run rotate @s ~0.03 ~-0.08

execute if score #rc_lvl djzc444_pd.calc matches 3 unless entity @s[tag=pd_amr_scope] if score #rc_par djzc444_pd.calc matches 0 run rotate @s ~-0.10 ~-0.30
execute if score #rc_lvl djzc444_pd.calc matches 3 unless entity @s[tag=pd_amr_scope] if score #rc_par djzc444_pd.calc matches 1 run rotate @s ~0.10 ~-0.30
execute if score #rc_lvl djzc444_pd.calc matches 3 if entity @s[tag=pd_amr_scope] if score #rc_par djzc444_pd.calc matches 0 run rotate @s ~-0.05 ~-0.14
execute if score #rc_lvl djzc444_pd.calc matches 3 if entity @s[tag=pd_amr_scope] if score #rc_par djzc444_pd.calc matches 1 run rotate @s ~0.05 ~-0.14

execute if score #rc_lvl djzc444_pd.calc matches 4 if score #rc_par djzc444_pd.calc matches 0 run rotate @s ~-0.16 ~-0.48
execute if score #rc_lvl djzc444_pd.calc matches 4 if score #rc_par djzc444_pd.calc matches 1 run rotate @s ~0.16 ~-0.48

execute if score #rc_lvl djzc444_pd.calc matches 5 if score #rc_par djzc444_pd.calc matches 0 run rotate @s ~-0.02 ~-0.04
execute if score #rc_lvl djzc444_pd.calc matches 5 if score #rc_par djzc444_pd.calc matches 1 run rotate @s ~0.02 ~-0.04
