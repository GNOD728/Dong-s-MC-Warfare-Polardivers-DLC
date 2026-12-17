# 通用毒气云每 tick 驱动（kind=1 地雷毒雾 12伤/s 即 6/0.5s ｜ kind=2 矛枪浓毒雾 16伤/s 即 8/0.5s ｜ 载具/炮台统一 1伤/s）
# 半径 4.5 格；持续释放黄绿毒雾粒子；每 0.5 秒结算魔法腐蚀伤害与反胃/失明/缓慢（原生联动冬战防化服）。
execute if score #clock djzc444_pd.tick20 matches 0 run particle minecraft:dust{color:[0.6,0.95,0.12],scale:2.2} ~ ~0.9 ~ 2.0 0.7 2.0 0 18 force
execute if score #clock djzc444_pd.tick20 matches 4 run particle minecraft:dust{color:[0.45,0.85,0.18],scale:2.4} ~ ~1.1 ~ 2.1 0.8 2.1 0 16 force
execute if score #clock djzc444_pd.tick20 matches 8 run particle minecraft:dust{color:[0.6,0.95,0.12],scale:2.2} ~ ~0.9 ~ 2.0 0.7 2.0 0 18 force
execute if score #clock djzc444_pd.tick20 matches 12 run particle minecraft:campfire_cosy_smoke ~ ~0.6 ~ 1.9 0.4 1.9 0.01 4 force
execute if score #clock djzc444_pd.tick20 matches 16 run particle minecraft:dust{color:[0.5,0.9,0.1],scale:2.3} ~ ~1.0 ~ 2.0 0.75 2.0 0 18 force

execute if score #clock djzc444_pd.tick20 matches 0 run function djzc444_pd:stratagem/entries/gas_mines/cloud_pulse
execute if score #clock djzc444_pd.tick20 matches 10 run function djzc444_pd:stratagem/entries/gas_mines/cloud_pulse

scoreboard players remove @s djzc444_pd.life 1
execute if score @s djzc444_pd.life matches ..0 run kill @s
