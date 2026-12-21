execute store result storage djzc444_pd:ui preset_ctx.uid int 1 run scoreboard players get @s djzc444_pd.uid
execute store result storage djzc444_pd:ui preset_ctx.slot int 1 run scoreboard players get #preset_slot djzc444_pd.calc
execute if score @s djzc444_pd.preset_lock matches 1 run return run function djzc444_pd:class/preset_load
function djzc444_pd:class/preset_save
