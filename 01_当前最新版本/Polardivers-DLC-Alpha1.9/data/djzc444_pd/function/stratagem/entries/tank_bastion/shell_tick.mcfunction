# 120mm 炮弹每 tick 驱动：每 tick 推进 3 步 × 1.8 格 = 5.4 格/tick（~108 格/秒超高初速）
scoreboard players operation #sh_mid djzc444_pd.mech_id = @s djzc444_pd.mech_id
scoreboard players set #sh_hit djzc444_pd.calc 0
function djzc444_pd:stratagem/entries/tank_bastion/shell_step
execute if score #sh_hit djzc444_pd.calc matches 0 run function djzc444_pd:stratagem/entries/tank_bastion/shell_step
execute if score #sh_hit djzc444_pd.calc matches 0 run function djzc444_pd:stratagem/entries/tank_bastion/shell_step
execute if score #sh_hit djzc444_pd.calc matches 1 run return 0

scoreboard players remove @s djzc444_pd.life 1
execute if score @s djzc444_pd.life matches ..0 run kill @s
