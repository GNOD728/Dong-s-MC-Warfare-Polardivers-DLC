data modify storage djzc444_pd:stratagem f_hud set value {hp:320,ammo:300,crew:1}
execute store result storage djzc444_pd:stratagem f_hud.hp int 1 run data get entity @e[type=horse,tag=pd_frv_cur,limit=1] Health 1
execute store result storage djzc444_pd:stratagem f_hud.ammo int 1 run scoreboard players get @e[type=horse,tag=pd_frv_cur,limit=1] djzc444_pd.m_ar
execute store result storage djzc444_pd:stratagem f_hud.crew int 1 run scoreboard players get #f_crew djzc444_pd.calc
function djzc444_pd:stratagem/entries/frv_m102/hud_show with storage djzc444_pd:stratagem f_hud
