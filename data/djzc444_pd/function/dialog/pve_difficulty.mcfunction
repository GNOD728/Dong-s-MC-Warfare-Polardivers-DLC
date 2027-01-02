# PVE 防守模式难度 1-10 选择对话框
data modify storage djzc444_pd:pve ui set value {diff:4}
execute store result storage djzc444_pd:pve ui.diff int 1 run scoreboard players get #diff djzc444_pd.pve
function djzc444_pd:pve/bot/labels
data modify storage djzc444_pd:pve ui.enemy set from storage djzc444_pd:pve enemy
data modify storage djzc444_pd:pve ui.level set from storage djzc444_pd:pve level
function djzc444_pd:dialog/pve_difficulty_show with storage djzc444_pd:pve ui
