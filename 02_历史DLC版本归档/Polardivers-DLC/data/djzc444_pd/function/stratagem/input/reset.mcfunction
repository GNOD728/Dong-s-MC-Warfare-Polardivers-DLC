# 清空当前玩家的输入序列（不清 in_lock，避免按住方向时重复触发）。
scoreboard players set @s djzc444_pd.seq_len 0
scoreboard players set @s djzc444_pd.seq_code 0
data modify storage djzc444_pd:stratagem input set value {uid:0}
execute store result storage djzc444_pd:stratagem input.uid int 1 run scoreboard players get @s djzc444_pd.uid
function djzc444_pd:stratagem/input/clear_storage with storage djzc444_pd:stratagem input
