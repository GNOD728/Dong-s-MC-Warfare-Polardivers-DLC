data modify storage djzc444_pd:stratagem p_hud set value {hp:400,crew:0,ammo:50,flares:1,fcd:0,hc:"green"}
execute store result storage djzc444_pd:stratagem p_hud.hp int 1 run data get entity @e[type=minecraft:happy_ghast,tag=pd_pelican_cur,limit=1] Health 1
execute store result storage djzc444_pd:stratagem p_hud.crew int 1 run scoreboard players get #p_crew djzc444_pd.calc
execute store result storage djzc444_pd:stratagem p_hud.ammo int 1 run scoreboard players get @e[type=minecraft:happy_ghast,tag=pd_pelican_cur,limit=1] djzc444_pd.m_ar
execute store result storage djzc444_pd:stratagem p_hud.flares int 1 run scoreboard players get @e[type=minecraft:happy_ghast,tag=pd_pelican_cur,limit=1] djzc444_pd.m_flags
execute store result score #fcd_s djzc444_pd.calc run scoreboard players get @e[type=minecraft:happy_ghast,tag=pd_pelican_cur,limit=1] djzc444_pd.m_cdl
scoreboard players add #fcd_s djzc444_pd.calc 19
scoreboard players operation #fcd_s djzc444_pd.calc /= #20 djzc444_pd.const
execute store result storage djzc444_pd:stratagem p_hud.fcd int 1 run scoreboard players get #fcd_s djzc444_pd.calc
execute store result score #php_hud djzc444_pd.calc run data get entity @e[type=minecraft:happy_ghast,tag=pd_pelican_cur,limit=1] Health 1
execute if score #php_hud djzc444_pd.calc matches ..200 run data modify storage djzc444_pd:stratagem p_hud.hc set value "yellow"
execute if score #php_hud djzc444_pd.calc matches ..100 run data modify storage djzc444_pd:stratagem p_hud.hc set value "red"
function djzc444_pd:stratagem/entries/pelican_transport/hud_show with storage djzc444_pd:stratagem p_hud
