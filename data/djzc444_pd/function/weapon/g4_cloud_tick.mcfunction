scoreboard players remove @s djzc444_pd.g_timer 1
execute if score @s djzc444_pd.g_timer matches ..0 run return run kill @s

# 每 4 tick 刷一次半径 7m × 高 2.5m 浓毒雾视觉
scoreboard players operation #gmod djzc444_pd.calc = @s djzc444_pd.g_timer
scoreboard players operation #gmod djzc444_pd.calc %= #4 djzc444_pd.const
execute if score #gmod djzc444_pd.calc matches 0 run particle minecraft:dust{color:[0.45,0.95,0.2],scale:2.2} ~ ~1.0 ~ 3.2 0.7 3.2 0 18 force

# 每秒（20 tick）结算一次 25 魔法伤害（载具/炮台降伤至 1/s，原生兼容冬战防化服）
scoreboard players operation #gsec djzc444_pd.calc = @s djzc444_pd.g_timer
scoreboard players operation #gsec djzc444_pd.calc %= #20 djzc444_pd.const
execute unless score #gsec djzc444_pd.calc matches 0 run return 0

execute positioned ~-7 ~-0.5 ~-7 as @e[dx=14,dy=2.5,dz=14,type=!minecraft:item,type=!minecraft:marker,type=!minecraft:armor_stand,type=!minecraft:block_display,type=!minecraft:item_display,type=!minecraft:text_display,type=!minecraft:experience_orb,type=!minecraft:area_effect_cloud,tag=!pd_mech_part,tag=!pd_bastion_part,tag=!pd_frv_part,tag=!pd_pelican_part,tag=!pd_sentry] run damage @s 25 minecraft:magic
execute positioned ~-7 ~-0.5 ~-7 as @a[dx=14,dy=2.5,dz=14] run effect give @s minecraft:nausea 4 1 true
execute positioned ~-7 ~-0.5 ~-7 as @a[dx=14,dy=2.5,dz=14] run effect give @s minecraft:slowness 2 1 true
execute positioned ~-7 ~-0.5 ~-7 as @e[dx=14,dy=2.5,dz=14,tag=pd_sentry] run damage @s 1 minecraft:magic
execute positioned ~-7 ~-0.5 ~-7 as @e[dx=14,dy=2.5,dz=14,tag=pd_mech_part] run damage @s 1 minecraft:magic
execute positioned ~-7 ~-0.5 ~-7 as @e[dx=14,dy=2.5,dz=14,tag=pd_bastion_part] run damage @s 1 minecraft:magic
execute positioned ~-7 ~-0.5 ~-7 as @e[dx=14,dy=2.5,dz=14,tag=pd_frv_part] run damage @s 1 minecraft:magic
execute positioned ~-7 ~-0.5 ~-7 as @e[dx=14,dy=2.5,dz=14,tag=pd_pelican_part] run damage @s 1 minecraft:magic
