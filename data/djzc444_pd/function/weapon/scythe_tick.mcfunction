# 自动换散热器倒计时
execute if score @s djzc444_pd.scythe_rld matches 1.. run scoreboard players remove @s djzc444_pd.scythe_rld 1
execute if score @s djzc444_pd.scythe_rld matches 1.. run return run title @s actionbar {text:"[LAS-5 长柄镰] 过热！正在自动更换散热器 (2.0s)...",color:"red"}

# 若不在手持或未按住右键，停止开火并按 8.5°/s（每 4 tick -17）散热
execute unless predicate djzc444_pd:holding_scythe_mainhand run scoreboard players set @s djzc444_pd.scythe_hold 0
execute if score @s djzc444_pd.scythe_hold matches 1.. run scoreboard players remove @s djzc444_pd.scythe_hold 1

scoreboard players add @s djzc444_pd.scythe_tick 1
execute if score @s djzc444_pd.scythe_tick matches 4.. run scoreboard players set @s djzc444_pd.scythe_tick 0

# 未开火时散热
execute if score @s djzc444_pd.scythe_hold matches 0 run scoreboard players set @s djzc444_pd.scythe_warm 0
execute if score @s djzc444_pd.scythe_hold matches 0 if score @s djzc444_pd.scythe_tick matches 0 if score @s djzc444_pd.scythe_heat matches 1.. run scoreboard players remove @s djzc444_pd.scythe_heat 17
execute if score @s djzc444_pd.scythe_heat matches ..0 run scoreboard players set @s djzc444_pd.scythe_heat 0
execute if score @s djzc444_pd.scythe_hold matches 0 unless predicate djzc444_pd:holding_scythe_mainhand run return 0
execute if score @s djzc444_pd.scythe_hold matches 0 run scoreboard players operation #lh_heat djzc444_pd.calc = @s djzc444_pd.scythe_heat
execute if score @s djzc444_pd.scythe_hold matches 0 run scoreboard players operation #lh_sinks djzc444_pd.calc = @s djzc444_pd.scythe_sinks
execute if score @s djzc444_pd.scythe_hold matches 0 run scoreboard players set #lh_name_id djzc444_pd.calc 1
execute if score @s djzc444_pd.scythe_hold matches 0 run return run function djzc444_pd:weapon/laser_hud_render

# 散热器耗尽保护
execute if score @s djzc444_pd.scythe_heat matches 1000.. if score @s djzc444_pd.scythe_sinks matches 0 run return run title @s actionbar {text:"[LAS-5 长柄镰] 已过热且散热器耗尽！",color:"red"}

# 0.2s（4 tick）预热
execute if score @s djzc444_pd.scythe_warm matches ..3 run scoreboard players add @s djzc444_pd.scythe_warm 1
execute if score @s djzc444_pd.scythe_warm matches ..3 run playsound minecraft:block.beacon.ambient player @s ~ ~ ~ 0.5 1.9
execute if score @s djzc444_pd.scythe_warm matches ..3 run return run title @s actionbar {text:"[LAS-5 长柄镰] 激光预热中...",color:"yellow"}

# 发射 200 格黄色激光束（每 4 tick 造成 3 直击 + 1 点燃，过热 +25 = 12.5°/s）
scoreboard players set #las_dist djzc444_pd.calc 0
scoreboard players set #las_hit djzc444_pd.calc 0
scoreboard players set #las_dmg djzc444_pd.calc 3
scoreboard players set #las_dmg_tick djzc444_pd.calc 0
execute if score @s djzc444_pd.scythe_tick matches 0 run scoreboard players set #las_dmg_tick djzc444_pd.calc 1
execute if score @s djzc444_pd.scythe_tick matches 2 run scoreboard players set #las_dmg_tick djzc444_pd.calc 2
tag @s add pd_las_shooter
execute anchored eyes positioned ^ ^ ^0.9 run function djzc444_pd:weapon/laser_ray
tag @s remove pd_las_shooter

execute if score @s djzc444_pd.scythe_tick matches 0 run playsound minecraft:block.beacon.power_select player @a[distance=..24] ~ ~ ~ 0.5 2.0
execute if score @s djzc444_pd.scythe_tick matches 0 run scoreboard players set #rc_lvl djzc444_pd.calc 5
execute if score @s djzc444_pd.scythe_tick matches 0 run function djzc444_pd:weapon/recoil_apply
execute if score @s djzc444_pd.scythe_tick matches 0 run scoreboard players add @s djzc444_pd.scythe_heat 25

# 达到 100°C 自动换散热器（仅当仍有备用散热器时更换）
execute if score @s djzc444_pd.scythe_heat matches 1000.. if score @s djzc444_pd.scythe_sinks matches 1.. run scoreboard players remove @s djzc444_pd.scythe_sinks 1
execute if score @s djzc444_pd.scythe_heat matches 1000.. if score @s djzc444_pd.scythe_sinks matches 0.. run scoreboard players set @s djzc444_pd.scythe_rld 40
execute if score @s djzc444_pd.scythe_rld matches 40 run scoreboard players set @s djzc444_pd.scythe_heat 0
execute if score @s djzc444_pd.scythe_rld matches 40 run playsound minecraft:block.fire.extinguish player @a[distance=..16] ~ ~ ~ 0.9 1.2

scoreboard players operation #lh_heat djzc444_pd.calc = @s djzc444_pd.scythe_heat
scoreboard players operation #lh_sinks djzc444_pd.calc = @s djzc444_pd.scythe_sinks
scoreboard players set #lh_name_id djzc444_pd.calc 1
function djzc444_pd:weapon/laser_hud_render
