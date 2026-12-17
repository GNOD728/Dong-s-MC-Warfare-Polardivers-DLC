# 阵亡钩子：清空当前输入并刷新个人 HUD。
# 支援武器由 class/death 负责清除；这里不额外动背包。
execute if score @s djzc444_pd.seq_len matches 1.. run function djzc444_pd:stratagem/input/reset
scoreboard players set @s djzc444_pd.in_lock 0
execute if entity @s[tag=pd_diver] run function djzc444_pd:stratagem/hud/refresh
