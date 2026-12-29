scoreboard players reset @s djzc444_pd.death
tag @s remove pd_dropping
tag @s remove pd_editing
tag @s remove pd_amr_scope
scoreboard players set @s djzc444_pd.drop_invul 0
attribute @s minecraft:fall_damage_multiplier base set 1.0
attribute @s minecraft:jump_strength base set 0.42
scoreboard players set @s djzc444_pd.lib_burst -1
scoreboard players set @s djzc444_pd.lib_hold 0
scoreboard players set @s djzc444_pd.lib_rld 0
scoreboard players set @s djzc444_pd.scorch_hold 0
scoreboard players set @s djzc444_pd.scorch_rld 0
scoreboard players set @s djzc444_pd.scythe_hold 0
scoreboard players set @s djzc444_pd.dag_hold 0
scoreboard players set @s djzc444_pd.peace_rld 0
scoreboard players set @s djzc444_pd.rclick 0
scoreboard players set @s djzc444_pd.amr_ammo 0
scoreboard players set @s djzc444_pd.amr_cd 0

# 死亡后清除所有支援型战备武器（APW-1 反器材步枪；若爆裂铳不是一号位主武器则一并清除）
execute unless score @s djzc444_pd.primary matches 2 run clear @s *[minecraft:custom_data~{tags:["pd_wea_eruptor"]}]
execute unless score @s djzc444_pd.primary matches 2 run clear @s *[minecraft:custom_data~{tags:["pd_ammo_eruptor"]}]
clear @s *[minecraft:custom_data~{tags:["pd_wea_amr"]}]
function djzc444_pd:stratagem/player/death

# 若为极地潜兵：自动补满解放者 400 发子弹、4 瓶治疗针、32 个金胡萝卜
execute if entity @s[tag=pd_diver] run function djzc444_pd:class/resupply
