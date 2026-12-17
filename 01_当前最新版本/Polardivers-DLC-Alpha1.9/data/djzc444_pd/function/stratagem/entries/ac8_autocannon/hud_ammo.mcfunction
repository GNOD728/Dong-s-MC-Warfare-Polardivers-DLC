data modify storage djzc444_pd:stratagem ac_hud set value {mode:"穿甲高爆",mc:"gold",mag:10,res:40}
execute if score @s djzc444_pd.ac_mode matches 1 run data modify storage djzc444_pd:stratagem ac_hud merge value {mode:"高射空爆",mc:"aqua"}
execute store result storage djzc444_pd:stratagem ac_hud.mag int 1 run scoreboard players get @s djzc444_pd.ac_mag
execute store result storage djzc444_pd:stratagem ac_hud.res int 1 run scoreboard players get @s djzc444_pd.ac_res
function djzc444_pd:stratagem/entries/ac8_autocannon/hud_ammo_show with storage djzc444_pd:stratagem ac_hud
