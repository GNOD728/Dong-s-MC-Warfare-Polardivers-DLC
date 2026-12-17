scoreboard players reset @s djzc444_pd.ui
scoreboard players enable @s djzc444_pd.ui
data modify storage djzc444_pd:ui menu set value {armor:"未选择",r:"空",g:"空",b:"空"}
execute if entity @s[tag=pd_pick_light] run data modify storage djzc444_pd:ui menu.armor set value "轻甲·迅捷 I"
execute if entity @s[tag=pd_pick_medium] run data modify storage djzc444_pd:ui menu.armor set value "中甲·常速"
execute if entity @s[tag=pd_pick_heavy] run data modify storage djzc444_pd:ui menu.armor set value "重甲·缓慢 I"
execute if entity @s[tag=pd_pick_r] run data modify storage djzc444_pd:ui menu.r set value "飞鹰 500kg"
execute if entity @s[tag=pd_pick_g] run data modify storage djzc444_pd:ui menu.g set value "哨戒机枪"
execute if entity @s[tag=pd_pick_b] run data modify storage djzc444_pd:ui menu.b set value "R-36 爆裂铳"
function djzc444_pd:dialog/loadout_dialog with storage djzc444_pd:ui menu
