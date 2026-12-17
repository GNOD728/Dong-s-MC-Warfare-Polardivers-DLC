# 采集堡垒全局血量、120mm主炮备弹/装填状态与同轴机枪备弹，向乘员显示 ActionBar
data modify storage djzc444_pd:stratagem b_hud set value {hp:0,am:0,mg:0,rld:"就绪",rc:"green",role:"单人"}
execute store result storage djzc444_pd:stratagem b_hud.hp int 1 run data get entity @e[type=horse,tag=pd_bastion_cur,limit=1] Health 1
execute store result storage djzc444_pd:stratagem b_hud.am int 1 run scoreboard players get @e[type=horse,tag=pd_bastion_cur,limit=1] djzc444_pd.m_al
execute store result storage djzc444_pd:stratagem b_hud.mg int 1 run scoreboard players get @e[type=horse,tag=pd_bastion_cur,limit=1] djzc444_pd.m_ar
execute if score @e[type=horse,tag=pd_bastion_cur,limit=1] djzc444_pd.m_cdl matches 1.. run data modify storage djzc444_pd:stratagem b_hud.rld set value "装填中"
execute if score @e[type=horse,tag=pd_bastion_cur,limit=1] djzc444_pd.m_cdl matches 1.. run data modify storage djzc444_pd:stratagem b_hud.rc set value "yellow"
execute if score @e[type=horse,tag=pd_bastion_cur,limit=1] djzc444_pd.m_al matches 0 run data modify storage djzc444_pd:stratagem b_hud.rld set value "无弹"
execute if score @e[type=horse,tag=pd_bastion_cur,limit=1] djzc444_pd.m_al matches 0 run data modify storage djzc444_pd:stratagem b_hud.rc set value "red"
execute if entity @e[type=horse,tag=pd_bastion_cur,tag=pd_has_gunner] run data modify storage djzc444_pd:stratagem b_hud.role set value "双人协同"

function djzc444_pd:stratagem/entries/tank_bastion/hud_show with storage djzc444_pd:stratagem b_hud
