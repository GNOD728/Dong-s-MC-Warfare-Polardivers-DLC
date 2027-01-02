bossbar set djzc444_pd:pve_wave players @a
# 刷新顶部波次 BossBar
data modify storage djzc444_pd:pve bar set value {diff:4,wave:1,alive:0,rem:0}
execute store result storage djzc444_pd:pve bar.diff int 1 run scoreboard players get #diff djzc444_pd.pve
execute store result storage djzc444_pd:pve bar.wave int 1 run scoreboard players get #wave djzc444_pd.pve
execute store result storage djzc444_pd:pve bar.alive int 1 run scoreboard players get #wave_alive djzc444_pd.pve
execute store result storage djzc444_pd:pve bar.rem int 1 run scoreboard players get #wave_rem djzc444_pd.pve
function djzc444_pd:pve/bot/labels
data modify storage djzc444_pd:pve bar.enemy set from storage djzc444_pd:pve enemy
data modify storage djzc444_pd:pve bar.level set from storage djzc444_pd:pve level
function djzc444_pd:pve/bossbar_apply with storage djzc444_pd:pve bar
