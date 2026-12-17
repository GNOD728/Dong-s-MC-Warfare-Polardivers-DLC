# 宏函数：创建/重建个人 BossBar。参数：uid
$bossbar remove pd:hud_$(uid)
$bossbar add pd:hud_$(uid) {text:"极地潜兵 战备",color:"gold"}
$bossbar set pd:hud_$(uid) max 100
$bossbar set pd:hud_$(uid) style notched_10
$bossbar set pd:hud_$(uid) color yellow
$bossbar set pd:hud_$(uid) players @s
$bossbar set pd:hud_$(uid) visible false
$data modify storage djzc444_pd:stratagem seq.u$(uid) set value ""
