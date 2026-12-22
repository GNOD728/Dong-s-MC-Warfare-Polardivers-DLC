# Alpha 2.1 后坐力系统（借鉴 djzc191 apply_recoil：/rotate 相对视角上抬 + 左右交替微散布，不打断移动）
# 参数：#rc_lvl djzc444_pd.calc
#   1=轻柔 (解放者), 2=中等 (焦土), 3=重型 (反器材/爆裂铳), 4=重炮 (机炮/矛枪), 5=激光微颤 (长柄镰)
scoreboard players add @s djzc444_pd.parity 0
execute if score @s djzc444_pd.parity matches 0 run scoreboard players set #rc_par djzc444_pd.calc 0
execute if score @s djzc444_pd.parity matches 1 run scoreboard players set #rc_par djzc444_pd.calc 1
execute if score #rc_par djzc444_pd.calc matches 0 run scoreboard players set @s djzc444_pd.parity 1
execute if score #rc_par djzc444_pd.calc matches 1 run scoreboard players set @s djzc444_pd.parity 0

# 开镜减半后坐力（反器材下蹲开镜 pd_amr_scope）
execute if score #rc_lvl djzc444_pd.calc matches 1 if score #rc_par djzc444_pd.calc matches 0 run rotate @s ~-0.14 ~-0.42
execute if score #rc_lvl djzc444_pd.calc matches 1 if score #rc_par djzc444_pd.calc matches 1 run rotate @s ~0.14 ~-0.42

execute if score #rc_lvl djzc444_pd.calc matches 2 if score #rc_par djzc444_pd.calc matches 0 run rotate @s ~-0.28 ~-0.85
execute if score #rc_lvl djzc444_pd.calc matches 2 if score #rc_par djzc444_pd.calc matches 1 run rotate @s ~0.28 ~-0.85

execute if score #rc_lvl djzc444_pd.calc matches 3 unless entity @s[tag=pd_amr_scope] if score #rc_par djzc444_pd.calc matches 0 run rotate @s ~-0.55 ~-1.85
execute if score #rc_lvl djzc444_pd.calc matches 3 unless entity @s[tag=pd_amr_scope] if score #rc_par djzc444_pd.calc matches 1 run rotate @s ~0.55 ~-1.85
execute if score #rc_lvl djzc444_pd.calc matches 3 if entity @s[tag=pd_amr_scope] if score #rc_par djzc444_pd.calc matches 0 run rotate @s ~-0.25 ~-0.90
execute if score #rc_lvl djzc444_pd.calc matches 3 if entity @s[tag=pd_amr_scope] if score #rc_par djzc444_pd.calc matches 1 run rotate @s ~0.25 ~-0.90

execute if score #rc_lvl djzc444_pd.calc matches 4 if score #rc_par djzc444_pd.calc matches 0 run rotate @s ~-0.75 ~-2.40
execute if score #rc_lvl djzc444_pd.calc matches 4 if score #rc_par djzc444_pd.calc matches 1 run rotate @s ~0.75 ~-2.40

execute if score #rc_lvl djzc444_pd.calc matches 5 if score #rc_par djzc444_pd.calc matches 0 run rotate @s ~-0.05 ~-0.08
execute if score #rc_lvl djzc444_pd.calc matches 5 if score #rc_par djzc444_pd.calc matches 1 run rotate @s ~0.05 ~-0.08
