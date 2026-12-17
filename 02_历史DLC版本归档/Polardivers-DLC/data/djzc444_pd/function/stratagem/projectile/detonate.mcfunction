# 倒计时结束：先标记为 2（脱离倒计时循环），再交给入口结算。
scoreboard players set @s djzc444_pd.landed 2

execute if score @s djzc444_pd.kind matches 1 run function djzc444_pd:stratagem/entries/eagle_500kg/detonate
execute if score @s djzc444_pd.kind matches 3 run function djzc444_pd:stratagem/entries/r36_eruptor/detonate

# 异常类型：直接移除，避免残留。
execute if score @s djzc444_pd.kind matches 2 run kill @s
