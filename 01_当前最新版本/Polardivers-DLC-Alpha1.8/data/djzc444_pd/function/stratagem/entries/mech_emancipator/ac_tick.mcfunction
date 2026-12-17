# 机炮烟花弹每 tick 前进 3 格（分 3 子步每步 1 格防穿墙），命中实体/方块或耗尽寿命即起爆（30 伤）。
function djzc444_pd:stratagem/entries/mech_emancipator/ac_step
execute unless entity @s run return 0
execute at @s run function djzc444_pd:stratagem/entries/mech_emancipator/ac_step
execute unless entity @s run return 0
execute at @s run function djzc444_pd:stratagem/entries/mech_emancipator/ac_step
execute unless entity @s run return 0

scoreboard players remove @s djzc444_pd.life 1
execute if score @s djzc444_pd.life matches ..0 at @s run function djzc444_pd:stratagem/entries/mech_emancipator/ac_impact
