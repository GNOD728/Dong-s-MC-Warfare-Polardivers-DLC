# 对局结束：先同步一次潜兵胜负增量，再判定「不屈披风」，最后清空单局统计
execute as @a[tag=pd_diver] run function djzc444_pd:advancement/player_tick
execute as @a[tag=pd_diver,gamemode=!spectator,scores={djzc444_pd.m_stim=4..}] run advancement grant @s only djzc444_pd:polardivers/stim_survivor
scoreboard players set @a djzc444_pd.m_kill 0
scoreboard players set @a djzc444_pd.m_death 0
scoreboard players set @a djzc444_pd.m_stim 0
scoreboard players set @a djzc444_pd.m_colors 0
