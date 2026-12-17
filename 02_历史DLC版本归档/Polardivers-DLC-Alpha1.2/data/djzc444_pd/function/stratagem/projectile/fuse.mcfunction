# 落地后的倒计时（飞鹰 30 tick 红柱 / 哨戒 30 tick 绿柱）。
scoreboard players remove @s djzc444_pd.fuse 1

# 每 tick 持续刷新 20 格高密度垂直光柱。
execute if score @s djzc444_pd.kind matches 1 run function djzc444_pd:stratagem/entries/eagle_500kg/beam_tick
execute if score @s djzc444_pd.kind matches 2 run function djzc444_pd:stratagem/entries/sentry_mg43/beam_tick

execute if score @s djzc444_pd.fuse matches ..0 run function djzc444_pd:stratagem/projectile/detonate
