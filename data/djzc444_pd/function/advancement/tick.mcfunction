# 极地潜兵成就每 tick 增量同步与阈值检测（仅对 tag=pd_diver 在线玩家累计）
execute as @a[tag=pd_diver] run function djzc444_pd:advancement/player_tick
scoreboard players reset @a[scores={djzc444_pd.stim_used=1..}] djzc444_pd.stim_used
