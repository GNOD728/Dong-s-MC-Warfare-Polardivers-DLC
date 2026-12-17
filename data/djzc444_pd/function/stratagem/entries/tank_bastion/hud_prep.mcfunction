# 采集堡垒全局血量、120mm主炮备弹/装填、同轴机枪备弹、原版防空导弹备弹与当前车组人数
data modify storage djzc444_pd:stratagem b_hud set value {hp:0,am:0,mg:0,sam:0,crew:1,rld:"就绪",rc:"green"}
execute store result storage djzc444_pd:stratagem b_hud.hp int 1 run data get entity @e[type=horse,tag=pd_bastion_cur,limit=1] Health 1
execute store result storage djzc444_pd:stratagem b_hud.am int 1 run scoreboard players get @e[type=horse,tag=pd_bastion_cur,limit=1] djzc444_pd.m_al
execute store result storage djzc444_pd:stratagem b_hud.mg int 1 run scoreboard players get @e[type=horse,tag=pd_bastion_cur,limit=1] djzc444_pd.m_ar
execute store result storage djzc444_pd:stratagem b_hud.sam int 1 run scoreboard players get @e[type=horse,tag=pd_bastion_cur,limit=1] djzc444_pd.m_flags
execute store result storage djzc444_pd:stratagem b_hud.crew int 1 run scoreboard players get #b_crew djzc444_pd.calc
execute if score @e[type=horse,tag=pd_bastion_cur,limit=1] djzc444_pd.m_cdl matches 1.. run data modify storage djzc444_pd:stratagem b_hud.rld set value "装填中"
execute if score @e[type=horse,tag=pd_bastion_cur,limit=1] djzc444_pd.m_cdl matches 1.. run data modify storage djzc444_pd:stratagem b_hud.rc set value "yellow"
execute if score @e[type=horse,tag=pd_bastion_cur,limit=1] djzc444_pd.m_al matches 0 run data modify storage djzc444_pd:stratagem b_hud.rld set value "无弹"
execute if score @e[type=horse,tag=pd_bastion_cur,limit=1] djzc444_pd.m_al matches 0 run data modify storage djzc444_pd:stratagem b_hud.rc set value "red"

function djzc444_pd:stratagem/entries/tank_bastion/hud_show with storage djzc444_pd:stratagem b_hud
