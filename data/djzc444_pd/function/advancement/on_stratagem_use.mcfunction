# 记录战略配备使用次数与红/绿/蓝三色位掩码（@s = 使用战备的玩家，#adv_col = 1红/2绿/4蓝）
scoreboard players add @s djzc444_pd.stat_strat 1
execute if score @s djzc444_pd.stat_strat matches 1.. run advancement grant @s only djzc444_pd:polardivers/strat1
execute if score @s djzc444_pd.stat_strat matches 25.. run advancement grant @s only djzc444_pd:polardivers/strat25
execute if score @s djzc444_pd.stat_strat matches 100.. run advancement grant @s only djzc444_pd:polardivers/strat100

execute if score #adv_col djzc444_pd.calc matches 1 unless score @s djzc444_pd.m_colors matches 1 unless score @s djzc444_pd.m_colors matches 3 unless score @s djzc444_pd.m_colors matches 5 unless score @s djzc444_pd.m_colors matches 7 run scoreboard players add @s djzc444_pd.m_colors 1
execute if score #adv_col djzc444_pd.calc matches 2 unless score @s djzc444_pd.m_colors matches 2 unless score @s djzc444_pd.m_colors matches 3 unless score @s djzc444_pd.m_colors matches 6 unless score @s djzc444_pd.m_colors matches 7 run scoreboard players add @s djzc444_pd.m_colors 2
execute if score #adv_col djzc444_pd.calc matches 4 unless score @s djzc444_pd.m_colors matches 4..7 run scoreboard players add @s djzc444_pd.m_colors 4
execute if score @s djzc444_pd.m_colors matches 7 run advancement grant @s only djzc444_pd:polardivers/tricolor_master
