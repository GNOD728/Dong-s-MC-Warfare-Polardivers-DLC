# AR-23 解放者每 tick 驱动：630 RPM 精确累加器（+525/tick，>=1000 开一枪）+ A+D 主动换弹（2.0s + 40帧逐tick平滑动画）
execute if score @s djzc444_pd.lib_rld matches 1.. run scoreboard players remove @s djzc444_pd.lib_rld 1
execute if score @s djzc444_pd.lib_rld matches 1.. if predicate djzc444_pd:holding_liberator_mainhand run function djzc444_pd:weapon/liberator_reload_anim
execute if score @s djzc444_pd.lib_rld matches 29 run playsound minecraft:item.crossbow.loading_start player @s ~ ~ ~ 0.7 1.3
execute if score @s djzc444_pd.lib_rld matches 14 run playsound minecraft:item.crossbow.loading_middle player @s ~ ~ ~ 0.8 1.2
execute if score @s djzc444_pd.lib_rld matches 10 run playsound minecraft:block.iron_trapdoor.close player @s ~ ~ ~ 0.65 1.5
execute if score @s djzc444_pd.lib_rld matches 6 run playsound minecraft:item.crossbow.loading_end player @s ~ ~ ~ 0.8 1.2
execute if score @s djzc444_pd.lib_rld matches 1.. run return run title @s actionbar {text:"[AR-23 解放者] 换弹中 (2.0s)...",color:"yellow"}

# 若本 tick 刚完成换弹
execute if score @s djzc444_pd.lib_rld matches 0 if entity @s[tag=pd_lib_reloading] run scoreboard players set @s djzc444_pd.lib_ammo 45
execute if score @s djzc444_pd.lib_rld matches 0 if entity @s[tag=pd_lib_reloading] run playsound minecraft:block.iron_door.close player @s ~ ~ ~ 0.85 1.55
execute if score @s djzc444_pd.lib_rld matches 0 if entity @s[tag=pd_lib_reloading] run tag @s remove pd_lib_reloading
execute if score @s djzc444_pd.lib_rld matches 0 if entity @s[tag=pd_lib_model_dirty] if predicate djzc444_pd:holding_liberator_mainhand run item modify entity @s weapon.mainhand djzc444_pd:lib_r00
execute if score @s djzc444_pd.lib_rld matches 0 if entity @s[tag=pd_lib_model_dirty] if predicate djzc444_pd:holding_liberator_mainhand run tag @s remove pd_lib_model_dirty
execute if score @s djzc444_pd.lib_rld matches 0 if entity @s[tag=!pd_lib_reloading] if predicate djzc444_pd:holding_liberator_mainhand if score @s djzc444_pd.lib_hold matches 0 if score @s djzc444_pd.lib_ammo matches ..44 if score @s djzc444_pd.lib_mags matches 1.. if predicate djzc444_pd:input_a if predicate djzc444_pd:input_d run scoreboard players set @s djzc444_pd.lib_rld 40

# 主动 A+D 换弹（即使正在开火也能打断换弹）
execute if score @s djzc444_pd.lib_rld matches 0 if predicate djzc444_pd:holding_liberator_mainhand if predicate djzc444_pd:input_a if predicate djzc444_pd:input_d if score @s djzc444_pd.lib_ammo matches ..44 if score @s djzc444_pd.lib_mags matches 1.. run scoreboard players set @s djzc444_pd.lib_rld 40
execute if score @s djzc444_pd.lib_rld matches 40 run scoreboard players remove @s djzc444_pd.lib_mags 1
execute if score @s djzc444_pd.lib_rld matches 40 run tag @s add pd_lib_reloading
execute if score @s djzc444_pd.lib_rld matches 40 run tag @s add pd_lib_model_dirty
execute if score @s djzc444_pd.lib_rld matches 40 run playsound minecraft:block.iron_trapdoor.open player @s ~ ~ ~ 0.85 1.35
execute if score @s djzc444_pd.lib_rld matches 40 run return run title @s actionbar {text:"[AR-23 解放者] 换弹中 (2.0s)...",color:"yellow"}

# 连射保持窗口递减
execute unless predicate djzc444_pd:holding_liberator run scoreboard players set @s djzc444_pd.lib_hold 0
execute if score @s djzc444_pd.lib_hold matches 1.. run scoreboard players remove @s djzc444_pd.lib_hold 1

# 松手时清零 RPM 累加器（防止点射攒半发）
execute if score @s djzc444_pd.lib_hold matches 0 run return run scoreboard players set @s djzc444_pd.lib_rpm 0

# 空仓处理
execute if score @s djzc444_pd.lib_ammo matches ..0 if score @s djzc444_pd.lib_mags matches 1.. run scoreboard players set @s djzc444_pd.lib_rld 40
execute if score @s djzc444_pd.lib_ammo matches ..0 if score @s djzc444_pd.lib_mags matches 1.. run scoreboard players remove @s djzc444_pd.lib_mags 1
execute if score @s djzc444_pd.lib_ammo matches ..0 if score @s djzc444_pd.lib_rld matches 40 run tag @s add pd_lib_reloading
execute if score @s djzc444_pd.lib_ammo matches ..0 if score @s djzc444_pd.lib_rld matches 40 run tag @s add pd_lib_model_dirty
execute if score @s djzc444_pd.lib_ammo matches ..0 if score @s djzc444_pd.lib_rld matches 40 run return run title @s actionbar {text:"[AR-23 解放者] 空仓自动换弹中 (2.0s)...",color:"yellow"}
execute if score @s djzc444_pd.lib_ammo matches ..0 run return run title @s actionbar {text:"AR-23 解放者 弹匣耗尽 (0/0)",color:"red"}

# 630 RPM 精确累加器：630 / 60 / 20 = 0.525 发/tick
scoreboard players add @s djzc444_pd.lib_rpm 525
execute if score @s djzc444_pd.lib_rpm matches 1000.. run scoreboard players remove @s djzc444_pd.lib_rpm 1000
execute if score @s djzc444_pd.lib_rpm matches 0..999 if entity @s[tag=pd_lib_fire_now] run tag @s remove pd_lib_fire_now
# 若上一步减去了 1000 则本 tick 开火（用临时标记判断）
execute if score @s djzc444_pd.lib_hold matches 1.. if score @s djzc444_pd.lib_rpm matches 525.. run return 0
execute if score @s djzc444_pd.lib_hold matches 1.. run function djzc444_pd:weapon/liberator_fire
