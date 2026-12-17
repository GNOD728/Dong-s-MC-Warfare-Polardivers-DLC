# 非潜水员/旁观者/清理时调用：隐藏并解除 HUD 绑定，但保留 BossBar 对象供下次复用。
execute if score @s djzc444_pd.uid matches 1.. run data modify storage djzc444_pd:stratagem hud set value {uid:0}
execute if score @s djzc444_pd.uid matches 1.. store result storage djzc444_pd:stratagem hud.uid int 1 run scoreboard players get @s djzc444_pd.uid
execute if score @s djzc444_pd.uid matches 1.. run function djzc444_pd:stratagem/hud/hide with storage djzc444_pd:stratagem hud
execute if score @s djzc444_pd.uid matches 1.. run function djzc444_pd:stratagem/input/clear_storage with storage djzc444_pd:stratagem hud

tag @s remove pd_hud
scoreboard players set @s djzc444_pd.hud_gen 0
scoreboard players reset @s djzc444_pd.seq_len
scoreboard players reset @s djzc444_pd.seq_code
scoreboard players set @s djzc444_pd.in_lock 0
