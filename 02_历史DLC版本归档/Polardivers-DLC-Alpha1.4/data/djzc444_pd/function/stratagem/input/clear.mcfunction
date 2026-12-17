function djzc444_pd:stratagem/input/reset
scoreboard players set @s djzc444_pd.in_lock 1
title @s actionbar {text:"输入已清除",color:"gray"}
playsound minecraft:ui.button.click master @s ~ ~ ~ 0.3 1.2
function djzc444_pd:stratagem/hud/refresh
