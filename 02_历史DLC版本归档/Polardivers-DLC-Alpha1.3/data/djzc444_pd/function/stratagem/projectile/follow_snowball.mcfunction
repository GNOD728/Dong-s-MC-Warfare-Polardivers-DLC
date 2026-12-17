# 用 pid 关联 marker 与雪球：
# 找到同 pid 的雪球 → 把 marker 传送到雪球当前坐标；
# 找不到 → 雪球已在上一 tick 撞地/撞墙消失，marker 停在最后真实落点，立刻进入 land。
scoreboard players operation #pd_cur djzc444_pd.pid = @s djzc444_pd.pid
tag @e[tag=pd_live] remove pd_live
execute as @e[type=snowball,tag=pd_ball_tracked] if score @s djzc444_pd.pid = #pd_cur djzc444_pd.pid run tag @s add pd_live
execute if entity @e[tag=pd_live] at @e[tag=pd_live,limit=1] run tp @s ~ ~ ~
execute unless entity @e[tag=pd_live] run function djzc444_pd:stratagem/projectile/land
