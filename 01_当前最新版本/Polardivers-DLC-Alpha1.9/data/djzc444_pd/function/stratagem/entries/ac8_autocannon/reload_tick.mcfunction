# 蹲下桥夹换弹驱动（废除全装填，统一为 2.5s / 50 tick 装入 1 枚 5 发桥夹；按住 Shift 连续装 2 次 = 5.0s 装满 10 发）
# 换弹期间强行施加缓慢 VII + 禁跳定身；中途松开 Shift 或切枪立即中断！

execute unless predicate djzc444_pd:holding_ac if score @s djzc444_pd.ac_rld matches 1.. run function djzc444_pd:stratagem/entries/ac8_autocannon/reload_cancel
execute unless predicate djzc444_pd:input_sneak if score @s djzc444_pd.ac_rld matches 1.. run function djzc444_pd:stratagem/entries/ac8_autocannon/reload_cancel
execute unless predicate djzc444_pd:holding_ac run return 0
execute unless predicate djzc444_pd:input_sneak run return 0

execute if score @s djzc444_pd.ac_mag matches 10.. run return 0
execute if score @s djzc444_pd.ac_res matches ..0 run return 0

# 启动一轮 5 发桥夹装填（固定 50 tick = 2.5s）
execute if score @s djzc444_pd.ac_rld matches 0 run scoreboard players set @s djzc444_pd.ac_rld 50
execute if entity @s[tag=!pd_ac_reloading] run playsound minecraft:block.iron_trapdoor.open player @s ~ ~ ~ 0.8 1.2
tag @s add pd_ac_reloading

# 换弹期间强行施加缓慢 VII + 属性禁跳定身（禁止使用 jump_boost 128 以免 1.21.11 跳上天）
effect give @s minecraft:slowness 1 6 true
attribute @s minecraft:jump_strength base set 0.0
scoreboard players remove @s djzc444_pd.ac_rld 1
execute if score @s djzc444_pd.ac_rld matches 25 run playsound minecraft:block.iron_trapdoor.close player @s ~ ~ ~ 0.8 1.4

execute if score @s djzc444_pd.ac_rld matches 1.. run title @s actionbar [{text:"⟳ 蹲下桥夹装填中 ",color:"gold",bold:true},{text:"(+5发 · 2.5s) ",color:"green"},{text:"保持按住 Shift",color:"gray"}]

execute if score @s djzc444_pd.ac_rld matches ..0 run function djzc444_pd:stratagem/entries/ac8_autocannon/reload_finish
