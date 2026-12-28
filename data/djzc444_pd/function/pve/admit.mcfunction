# 同一 tick 使用多枚蛋时逐只占用空位
execute if score #admitted djzc444_pd.pve_calc matches 1024.. run return run kill @s
scoreboard players add #admitted djzc444_pd.pve_calc 1
function djzc444_pd:pve/mob_init
