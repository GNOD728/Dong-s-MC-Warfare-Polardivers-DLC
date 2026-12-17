# 按 pid 收起当前投掷物对应的信标光柱（起爆/部署时调用）。
scoreboard players operation #pd_cur djzc444_pd.pid = @s djzc444_pd.pid
execute at @s run particle minecraft:end_rod ~ ~1 ~ 0.3 1 0.3 0.05 12 force
execute as @e[type=block_display,tag=pd_beam] if score @s djzc444_pd.pid = #pd_cur djzc444_pd.pid run kill @s
