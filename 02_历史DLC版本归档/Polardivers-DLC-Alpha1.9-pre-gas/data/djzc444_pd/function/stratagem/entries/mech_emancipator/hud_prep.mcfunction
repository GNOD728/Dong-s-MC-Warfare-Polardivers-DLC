data modify storage djzc444_pd:stratagem mech_hud set value {hp:550,al:100,ar:100,hal:0,har:0,hll:0,hlr:0}
execute store result storage djzc444_pd:stratagem mech_hud.hp int 1 run data get entity @e[type=horse,tag=pd_mech_cur,limit=1] Health 1
execute store result storage djzc444_pd:stratagem mech_hud.al int 1 run scoreboard players get @e[type=horse,tag=pd_mech_cur,limit=1] djzc444_pd.m_al
execute store result storage djzc444_pd:stratagem mech_hud.ar int 1 run scoreboard players get @e[type=horse,tag=pd_mech_cur,limit=1] djzc444_pd.m_ar

execute as @e[type=villager,tag=pd_mech_hb_al] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id store result storage djzc444_pd:stratagem mech_hud.hal int 1 run data get entity @s Health 1
execute as @e[type=villager,tag=pd_mech_hb_ar] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id store result storage djzc444_pd:stratagem mech_hud.har int 1 run data get entity @s Health 1
execute as @e[type=villager,tag=pd_mech_hb_ll] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id store result storage djzc444_pd:stratagem mech_hud.hll int 1 run data get entity @s Health 1
execute as @e[type=villager,tag=pd_mech_hb_lr] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id store result storage djzc444_pd:stratagem mech_hud.hlr int 1 run data get entity @s Health 1

function djzc444_pd:stratagem/entries/mech_emancipator/hud_pilot with storage djzc444_pd:stratagem mech_hud
