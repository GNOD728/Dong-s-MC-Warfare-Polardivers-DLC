# 每 tick 检测测试假人血量变化，精确到 0.1 HP 实时播报实际掉血并刷新头顶血量。
execute store result score #hp_now djzc444_pd.calc run data get entity @s Health 10
execute if score #hp_now djzc444_pd.calc < @s djzc444_pd.hp_prev run function djzc444_pd:dummy/on_hit
execute if score #hp_now djzc444_pd.calc > @s djzc444_pd.hp_prev run scoreboard players operation @s djzc444_pd.hp_prev = #hp_now djzc444_pd.calc
