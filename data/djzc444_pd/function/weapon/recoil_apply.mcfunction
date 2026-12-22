# Alpha 2.1 后坐力系统（借鉴 djzc191 apply_recoil：强手感视角上抬 + 左右交替散布 + 冬战原生水平后推冲量）
# 参数：#rc_lvl djzc444_pd.calc
#   1=轻柔 (解放者), 2=中等 (焦土), 3=重型 (反器材/爆裂铳), 4=重炮 (机炮/矛枪), 5=激光微颤 (长柄镰)
scoreboard players add @s djzc444_pd.parity 0
execute if score @s djzc444_pd.parity matches 0 run scoreboard players set #rc_par djzc444_pd.calc 0
execute if score @s djzc444_pd.parity matches 1 run scoreboard players set #rc_par djzc444_pd.calc 1
execute if score #rc_par djzc444_pd.calc matches 0 run scoreboard players set @s djzc444_pd.parity 1
execute if score #rc_par djzc444_pd.calc matches 1 run scoreboard players set @s djzc444_pd.parity 0

# 触发冬战原生水平反向冲量（需武器携带 djzc444:recoil:1）
tag @s add djzc.recoil_fire

# 视角上抬 + 左右交替散布（开镜 pd_amr_scope 自动减半）
execute if score #rc_lvl djzc444_pd.calc matches 1 if score #rc_par djzc444_pd.calc matches 0 run rotate @s ~-0.55 ~-1.60
execute if score #rc_lvl djzc444_pd.calc matches 1 if score #rc_par djzc444_pd.calc matches 1 run rotate @s ~0.55 ~-1.60

execute if score #rc_lvl djzc444_pd.calc matches 2 if score #rc_par djzc444_pd.calc matches 0 run rotate @s ~-0.95 ~-2.80
execute if score #rc_lvl djzc444_pd.calc matches 2 if score #rc_par djzc444_pd.calc matches 1 run rotate @s ~0.95 ~-2.80

execute if score #rc_lvl djzc444_pd.calc matches 3 unless entity @s[tag=pd_amr_scope] if score #rc_par djzc444_pd.calc matches 0 run rotate @s ~-1.50 ~-4.80
execute if score #rc_lvl djzc444_pd.calc matches 3 unless entity @s[tag=pd_amr_scope] if score #rc_par djzc444_pd.calc matches 1 run rotate @s ~1.50 ~-4.80
execute if score #rc_lvl djzc444_pd.calc matches 3 if entity @s[tag=pd_amr_scope] if score #rc_par djzc444_pd.calc matches 0 run rotate @s ~-0.70 ~-2.20
execute if score #rc_lvl djzc444_pd.calc matches 3 if entity @s[tag=pd_amr_scope] if score #rc_par djzc444_pd.calc matches 1 run rotate @s ~0.70 ~-2.20

execute if score #rc_lvl djzc444_pd.calc matches 4 if score #rc_par djzc444_pd.calc matches 0 run rotate @s ~-2.10 ~-6.20
execute if score #rc_lvl djzc444_pd.calc matches 4 if score #rc_par djzc444_pd.calc matches 1 run rotate @s ~2.10 ~-6.20

execute if score #rc_lvl djzc444_pd.calc matches 5 if score #rc_par djzc444_pd.calc matches 0 run rotate @s ~-0.22 ~-0.38
execute if score #rc_lvl djzc444_pd.calc matches 5 if score #rc_par djzc444_pd.calc matches 1 run rotate @s ~0.22 ~-0.38
