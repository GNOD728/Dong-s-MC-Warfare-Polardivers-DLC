# 刚转职为极地潜兵时同步基线（防止非潜兵期间的击杀/死亡/胜负混入潜兵累计统计）
scoreboard players add @s djzc444_pd.stat_strat 0
scoreboard players add @s djzc444_pd.stat_win 0
scoreboard players add @s djzc444_pd.stat_loss 0
scoreboard players add @s djzc444_pd.stat_kill 0
scoreboard players add @s djzc444_pd.stat_death 0
scoreboard players add @s djzc444_pd.stat_fight 0
scoreboard players add @s djzc444_pd.m_kill 0
scoreboard players add @s djzc444_pd.m_death 0
scoreboard players add @s djzc444_pd.m_stim 0
scoreboard players add @s djzc444_pd.m_colors 0
scoreboard players reset @s djzc444_pd.stim_used

scoreboard players operation @s djzc444_pd.prev_win = @s djzc.fight_win
scoreboard players operation @s djzc444_pd.prev_loss = @s djzc.fight_lost
scoreboard players operation @s djzc444_pd.prev_kill = @s djzc.stat_kill
scoreboard players operation @s djzc444_pd.prev_death = @s djzc.stat_death
scoreboard players operation @s djzc444_pd.prev_fight = @s djzc.fight

advancement grant @s only djzc444_pd:polardivers/root
advancement grant @s only djzc444_pd:polardivers/cat_match
advancement grant @s only djzc444_pd:polardivers/cat_special
advancement grant @s only djzc444_pd:polardivers/cat_cumulative
