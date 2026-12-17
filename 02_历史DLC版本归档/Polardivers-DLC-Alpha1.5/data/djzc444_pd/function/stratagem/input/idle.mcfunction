# 未手持呼叫器或已松开潜行键：解除锁位、静默清空残留序列并解锁。
execute if entity @s[tag=pd_input_lock] run effect clear @s minecraft:slowness
tag @s remove pd_input_lock
execute if score @s djzc444_pd.seq_len matches 1.. run function djzc444_pd:stratagem/input/reset
scoreboard players set @s djzc444_pd.in_lock 0
