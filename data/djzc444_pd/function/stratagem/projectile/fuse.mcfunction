# 落地后的倒计时（飞鹰500 30t / 空袭 20t / 轨道凝固汽油弹 60t / 哨戒 30t / 火箭炮 30t）。
scoreboard players remove @s djzc444_pd.fuse 1

# 每 tick 持续刷新 100 格高密度垂直光柱。
execute if score @s djzc444_pd.kind matches 1 run function djzc444_pd:stratagem/entries/eagle_500kg/beam_tick
execute if score @s djzc444_pd.kind matches 4 run function djzc444_pd:stratagem/entries/eagle_500kg/beam_tick
execute if score @s djzc444_pd.kind matches 6 run function djzc444_pd:stratagem/entries/eagle_500kg/beam_tick
execute if score @s djzc444_pd.kind matches 2 run function djzc444_pd:stratagem/entries/sentry_mg43/beam_tick
execute if score @s djzc444_pd.kind matches 5 run function djzc444_pd:stratagem/entries/sentry_mg43/beam_tick
execute if score @s djzc444_pd.kind matches 8 run function djzc444_pd:stratagem/entries/sentry_mg43/beam_tick
execute if score @s djzc444_pd.kind matches 7 run function djzc444_pd:stratagem/entries/mech_emancipator/beam_tick
execute if score @s djzc444_pd.kind matches 9 run function djzc444_pd:stratagem/entries/mech_emancipator/beam_tick
execute if score @s djzc444_pd.kind matches 10 run function djzc444_pd:stratagem/entries/mech_emancipator/beam_tick
execute if score @s djzc444_pd.kind matches 11 run function djzc444_pd:stratagem/entries/mech_emancipator/beam_tick
execute if score @s djzc444_pd.kind matches 12..13 run function djzc444_pd:stratagem/entries/eagle_500kg/beam_tick
execute if score @s djzc444_pd.kind matches 14 run function djzc444_pd:stratagem/entries/sentry_mg43/beam_tick

execute if score @s djzc444_pd.fuse matches ..0 run function djzc444_pd:stratagem/projectile/detonate
