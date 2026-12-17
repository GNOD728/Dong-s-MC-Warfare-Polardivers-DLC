# 用 pid 关联 marker 与 R-36 母弹烟花：
# 烟花还在飞 → marker 同步到烟花坐标；烟花消失/引爆 → marker 停在爆心，立刻结算。
scoreboard players operation #pd_cur djzc444_pd.pid = @s djzc444_pd.pid
tag @e[tag=pd_live] remove pd_live
execute as @e[type=firework_rocket,tag=pd_r36_tracked] if score @s djzc444_pd.pid = #pd_cur djzc444_pd.pid run tag @s add pd_live
execute if entity @e[tag=pd_live] at @e[tag=pd_live,limit=1] run tp @s ~ ~ ~
execute unless entity @e[tag=pd_live] run function djzc444_pd:stratagem/projectile/land
