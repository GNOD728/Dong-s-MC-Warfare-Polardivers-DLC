particle minecraft:explosion_emitter ~ ~ ~ 0 0 0 0 2 force
particle minecraft:flame ~ ~ ~ 2.5 1.5 2.5 0.15 60 force
particle minecraft:large_smoke ~ ~ ~ 2.8 1.8 2.8 0.08 40 force
playsound minecraft:entity.generic.explode master @a[distance=..80] ~ ~ ~ 2.0 0.55

# 计算弹头瞬时速率估算直击伤害（基准 250，俯冲加快 > 250，抛射减速 < 250）
scoreboard players operation #uvx djzc444_pd.calc = @s djzc444_pd.proj_vx
scoreboard players operation #uvy djzc444_pd.calc = @s djzc444_pd.proj_vy
scoreboard players operation #uvz djzc444_pd.calc = @s djzc444_pd.proj_vz
execute if score #uvx djzc444_pd.calc matches ..-1 run scoreboard players operation #uvx djzc444_pd.calc *= #neg1 djzc444_pd.const
execute if score #uvy djzc444_pd.calc matches ..-1 run scoreboard players operation #uvy djzc444_pd.calc *= #neg1 djzc444_pd.const
execute if score #uvz djzc444_pd.calc matches ..-1 run scoreboard players operation #uvz djzc444_pd.calc *= #neg1 djzc444_pd.const
# 曼哈顿近似速率 -> 映射至 150~400 直击区间（水平初速约 1000 对应 250 伤）
scoreboard players operation #uspd djzc444_pd.calc = #uvx djzc444_pd.calc
scoreboard players operation #uspd djzc444_pd.calc += #uvy djzc444_pd.calc
scoreboard players operation #uspd djzc444_pd.calc += #uvz djzc444_pd.calc
scoreboard players operation #uspd djzc444_pd.calc /= #4 djzc444_pd.const
execute if score #uspd djzc444_pd.calc matches ..150 run scoreboard players set #uspd djzc444_pd.calc 150
execute if score #uspd djzc444_pd.calc matches 400.. run scoreboard players set #uspd djzc444_pd.calc 400
execute store result storage djzc444_pd:ui dmg_ctx.val int 1 run scoreboard players get #uspd djzc444_pd.calc

# 直击伤害
execute if score #ult_hit djzc444_pd.calc matches 2 positioned ~-1.0 ~-1.0 ~-1.0 as @e[dx=2.0,dy=2.0,dz=2.0,tag=!pd_sentry_part,type=!#djzc444_pd:ray_ignore,sort=nearest,limit=1] unless entity @s[type=player,gamemode=spectator] run function djzc444_pd:weapon/ultimatum_dmg_macro with storage djzc444_pd:ui dmg_ctx

# 500 点范围爆炸伤害
execute as @e[tag=!pd_sentry_part,type=!#djzc444_pd:ray_ignore,distance=..5.0] unless entity @s[type=player,gamemode=spectator] run damage @s 500 minecraft:explosion

# 对重甲单位（载具/机甲/炮台/下界合金甲）额外造成 500 点伤害
execute as @e[tag=pd_mech_part,distance=..5.0] run damage @s 500 minecraft:explosion
execute as @e[tag=pd_bastion_part,distance=..5.0] run damage @s 500 minecraft:explosion
execute as @e[tag=pd_frv_part,distance=..5.0] run damage @s 500 minecraft:explosion
execute as @e[tag=pd_pelican_part,distance=..5.0] run damage @s 500 minecraft:explosion
execute as @e[tag=pd_sentry,distance=..5.0] run damage @s 500 minecraft:explosion
execute as @a[predicate=djzc444_pd:wearing_netherite,distance=..5.0] run damage @s 500 minecraft:explosion

scoreboard players operation #cur_upid djzc444_pd.pid = @s djzc444_pd.pid
execute as @e[type=minecraft:block_display,tag=pd_ult_vis] if score @s djzc444_pd.pid = #cur_upid djzc444_pd.pid run kill @s
kill @s
