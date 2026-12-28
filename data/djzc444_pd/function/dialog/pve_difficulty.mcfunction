# PVE 防守模式难度 1-10 选择对话框
data modify storage djzc444_pd:pve ui set value {diff:4}
execute store result storage djzc444_pd:pve ui.diff int 1 run scoreboard players get #diff djzc444_pd.pve
function djzc444_pd:dialog/pve_difficulty_show with storage djzc444_pd:pve ui
