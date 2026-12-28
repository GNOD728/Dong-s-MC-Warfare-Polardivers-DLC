scoreboard players reset @s djzc444_pd.ui
scoreboard players enable @s djzc444_pd.ui
data modify storage djzc444_pd:ui menu set value {primary:"空",cp:"dark_gray",secondary:"空",cs:"dark_gray",grenade:"空",cg:"dark_gray",armor:"中甲·常速(默认)",s1:"空",c1:"dark_gray",s2:"空",c2:"dark_gray",s3:"空",c3:"dark_gray",s4:"空",c4:"dark_gray",minute:0,second:0,uid:0,p1:"空",p2:"空",p3:"空",lock_state:"未锁定·点击预设槽保存"}
execute store result storage djzc444_pd:ui menu.minute int 1 run scoreboard players get 分 djzc.time
execute store result storage djzc444_pd:ui menu.second int 1 run scoreboard players get 秒 djzc.time
execute store result storage djzc444_pd:ui menu.uid int 1 run scoreboard players get @s djzc444_pd.uid
execute if score @s djzc444_pd.pick_primary matches 1 run data modify storage djzc444_pd:ui menu merge value {primary:"解放者",cp:"yellow"}
execute if score @s djzc444_pd.pick_primary matches 2 run data modify storage djzc444_pd:ui menu merge value {primary:"爆裂铳",cp:"aqua"}
execute if score @s djzc444_pd.pick_primary matches 3 run data modify storage djzc444_pd:ui menu merge value {primary:"PLAS-1 焦土",cp:"blue"}
execute if score @s djzc444_pd.pick_primary matches 4 run data modify storage djzc444_pd:ui menu merge value {primary:"LAS-5 长柄镰",cp:"gold"}
execute if score @s djzc444_pd.pick_secondary matches 1 run data modify storage djzc444_pd:ui menu merge value {secondary:"GP-20 最后通牒",cs:"red"}
execute if score @s djzc444_pd.pick_secondary matches 2 run data modify storage djzc444_pd:ui menu merge value {secondary:"P-2 和平制造者",cs:"yellow"}
execute if score @s djzc444_pd.pick_secondary matches 3 run data modify storage djzc444_pd:ui menu merge value {secondary:"LAS-7 匕首",cs:"gold"}
execute if score @s djzc444_pd.pick_grenade matches 1 run data modify storage djzc444_pd:ui menu merge value {grenade:"G-12 高爆弹",cg:"red"}
execute if score @s djzc444_pd.pick_grenade matches 2 run data modify storage djzc444_pd:ui menu merge value {grenade:"G-4 毒气榴弹",cg:"green"}
execute if entity @s[tag=pd_pick_light] run data modify storage djzc444_pd:ui menu.armor set value "轻甲·+20%移速"
execute if entity @s[tag=pd_pick_medium] run data modify storage djzc444_pd:ui menu.armor set value "中甲·常速"
execute if entity @s[tag=pd_pick_heavy] run data modify storage djzc444_pd:ui menu.armor set value "重甲·-15%移速"
execute if score @s djzc444_pd.preset_lock matches 1 run data modify storage djzc444_pd:ui menu.lock_state set value "已锁定·点击预设槽读取"

# 槽 1
execute if score @s djzc444_pd.pick_r matches 1 run data modify storage djzc444_pd:ui menu merge value {s1:"飞鹰500kg",c1:"red"}
execute if score @s djzc444_pd.pick_r matches 2 run data modify storage djzc444_pd:ui menu merge value {s1:"飞鹰空袭",c1:"red"}
execute if score @s djzc444_pd.pick_r matches 3 run data modify storage djzc444_pd:ui menu merge value {s1:"哨戒机枪",c1:"green"}
execute if score @s djzc444_pd.pick_r matches 4 run data modify storage djzc444_pd:ui menu merge value {s1:"火箭哨戒炮",c1:"green"}
execute if score @s djzc444_pd.pick_r matches 5 run data modify storage djzc444_pd:ui menu merge value {s1:"爆裂铳",c1:"aqua"}
execute if score @s djzc444_pd.pick_r matches 6 run data modify storage djzc444_pd:ui menu merge value {s1:"反器材步枪",c1:"aqua"}
execute if score @s djzc444_pd.pick_r matches 7 run data modify storage djzc444_pd:ui menu merge value {s1:"轨道凝固汽油弹",c1:"red"}
execute if score @s djzc444_pd.pick_r matches 8 run data modify storage djzc444_pd:ui menu merge value {s1:"解放者外骨骼",c1:"aqua"}
execute if score @s djzc444_pd.pick_r matches 9 run data modify storage djzc444_pd:ui menu merge value {s1:"机炮",c1:"aqua"}
execute if score @s djzc444_pd.pick_r matches 10 run data modify storage djzc444_pd:ui menu merge value {s1:"毒气地雷",c1:"green"}
execute if score @s djzc444_pd.pick_r matches 11 run data modify storage djzc444_pd:ui menu merge value {s1:"矛枪",c1:"aqua"}
execute if score @s djzc444_pd.pick_r matches 12 run data modify storage djzc444_pd:ui menu merge value {s1:"堡垒坦克歼击车",c1:"aqua"}
execute if score @s djzc444_pd.pick_r matches 13 run data modify storage djzc444_pd:ui menu merge value {s1:"M-102快速侦察载具",c1:"aqua"}
execute if score @s djzc444_pd.pick_r matches 14 run data modify storage djzc444_pd:ui menu merge value {s1:"鹈鹕二号空中运输机",c1:"aqua"}
execute if score @s djzc444_pd.pick_r matches 15 run data modify storage djzc444_pd:ui menu merge value {s1:"轨道激光",c1:"red"}
execute if score @s djzc444_pd.pick_r matches 16 run data modify storage djzc444_pd:ui menu merge value {s1:"飞鹰扫射",c1:"red"}
execute if score @s djzc444_pd.pick_r matches 17 run data modify storage djzc444_pd:ui menu merge value {s1:"火焰哨戒炮",c1:"green"}

# 槽 2
execute if score @s djzc444_pd.pick_g matches 1 run data modify storage djzc444_pd:ui menu merge value {s2:"飞鹰500kg",c2:"red"}
execute if score @s djzc444_pd.pick_g matches 2 run data modify storage djzc444_pd:ui menu merge value {s2:"飞鹰空袭",c2:"red"}
execute if score @s djzc444_pd.pick_g matches 3 run data modify storage djzc444_pd:ui menu merge value {s2:"哨戒机枪",c2:"green"}
execute if score @s djzc444_pd.pick_g matches 4 run data modify storage djzc444_pd:ui menu merge value {s2:"火箭哨戒炮",c2:"green"}
execute if score @s djzc444_pd.pick_g matches 5 run data modify storage djzc444_pd:ui menu merge value {s2:"爆裂铳",c2:"aqua"}
execute if score @s djzc444_pd.pick_g matches 6 run data modify storage djzc444_pd:ui menu merge value {s2:"反器材步枪",c2:"aqua"}
execute if score @s djzc444_pd.pick_g matches 7 run data modify storage djzc444_pd:ui menu merge value {s2:"轨道凝固汽油弹",c2:"red"}
execute if score @s djzc444_pd.pick_g matches 8 run data modify storage djzc444_pd:ui menu merge value {s2:"解放者外骨骼",c2:"aqua"}
execute if score @s djzc444_pd.pick_g matches 9 run data modify storage djzc444_pd:ui menu merge value {s2:"机炮",c2:"aqua"}
execute if score @s djzc444_pd.pick_g matches 10 run data modify storage djzc444_pd:ui menu merge value {s2:"毒气地雷",c2:"green"}
execute if score @s djzc444_pd.pick_g matches 11 run data modify storage djzc444_pd:ui menu merge value {s2:"矛枪",c2:"aqua"}
execute if score @s djzc444_pd.pick_g matches 12 run data modify storage djzc444_pd:ui menu merge value {s2:"堡垒坦克歼击车",c2:"aqua"}
execute if score @s djzc444_pd.pick_g matches 13 run data modify storage djzc444_pd:ui menu merge value {s2:"M-102快速侦察载具",c2:"aqua"}
execute if score @s djzc444_pd.pick_g matches 14 run data modify storage djzc444_pd:ui menu merge value {s2:"鹈鹕二号空中运输机",c2:"aqua"}
execute if score @s djzc444_pd.pick_g matches 15 run data modify storage djzc444_pd:ui menu merge value {s2:"轨道激光",c2:"red"}
execute if score @s djzc444_pd.pick_g matches 16 run data modify storage djzc444_pd:ui menu merge value {s2:"飞鹰扫射",c2:"red"}
execute if score @s djzc444_pd.pick_g matches 17 run data modify storage djzc444_pd:ui menu merge value {s2:"火焰哨戒炮",c2:"green"}

# 槽 3
execute if score @s djzc444_pd.pick_b matches 1 run data modify storage djzc444_pd:ui menu merge value {s3:"飞鹰500kg",c3:"red"}
execute if score @s djzc444_pd.pick_b matches 2 run data modify storage djzc444_pd:ui menu merge value {s3:"飞鹰空袭",c3:"red"}
execute if score @s djzc444_pd.pick_b matches 3 run data modify storage djzc444_pd:ui menu merge value {s3:"哨戒机枪",c3:"green"}
execute if score @s djzc444_pd.pick_b matches 4 run data modify storage djzc444_pd:ui menu merge value {s3:"火箭哨戒炮",c3:"green"}
execute if score @s djzc444_pd.pick_b matches 5 run data modify storage djzc444_pd:ui menu merge value {s3:"爆裂铳",c3:"aqua"}
execute if score @s djzc444_pd.pick_b matches 6 run data modify storage djzc444_pd:ui menu merge value {s3:"反器材步枪",c3:"aqua"}
execute if score @s djzc444_pd.pick_b matches 7 run data modify storage djzc444_pd:ui menu merge value {s3:"轨道凝固汽油弹",c3:"red"}
execute if score @s djzc444_pd.pick_b matches 8 run data modify storage djzc444_pd:ui menu merge value {s3:"解放者外骨骼",c3:"aqua"}
execute if score @s djzc444_pd.pick_b matches 9 run data modify storage djzc444_pd:ui menu merge value {s3:"机炮",c3:"aqua"}
execute if score @s djzc444_pd.pick_b matches 10 run data modify storage djzc444_pd:ui menu merge value {s3:"毒气地雷",c3:"green"}
execute if score @s djzc444_pd.pick_b matches 11 run data modify storage djzc444_pd:ui menu merge value {s3:"矛枪",c3:"aqua"}
execute if score @s djzc444_pd.pick_b matches 12 run data modify storage djzc444_pd:ui menu merge value {s3:"堡垒坦克歼击车",c3:"aqua"}
execute if score @s djzc444_pd.pick_b matches 13 run data modify storage djzc444_pd:ui menu merge value {s3:"M-102快速侦察载具",c3:"aqua"}
execute if score @s djzc444_pd.pick_b matches 14 run data modify storage djzc444_pd:ui menu merge value {s3:"鹈鹕二号空中运输机",c3:"aqua"}
execute if score @s djzc444_pd.pick_b matches 15 run data modify storage djzc444_pd:ui menu merge value {s3:"轨道激光",c3:"red"}
execute if score @s djzc444_pd.pick_b matches 16 run data modify storage djzc444_pd:ui menu merge value {s3:"飞鹰扫射",c3:"red"}
execute if score @s djzc444_pd.pick_b matches 17 run data modify storage djzc444_pd:ui menu merge value {s3:"火焰哨戒炮",c3:"green"}

# 槽 4
execute if score @s djzc444_pd.pick_4 matches 1 run data modify storage djzc444_pd:ui menu merge value {s4:"飞鹰500kg",c4:"red"}
execute if score @s djzc444_pd.pick_4 matches 2 run data modify storage djzc444_pd:ui menu merge value {s4:"飞鹰空袭",c4:"red"}
execute if score @s djzc444_pd.pick_4 matches 3 run data modify storage djzc444_pd:ui menu merge value {s4:"哨戒机枪",c4:"green"}
execute if score @s djzc444_pd.pick_4 matches 4 run data modify storage djzc444_pd:ui menu merge value {s4:"火箭哨戒炮",c4:"green"}
execute if score @s djzc444_pd.pick_4 matches 5 run data modify storage djzc444_pd:ui menu merge value {s4:"爆裂铳",c4:"aqua"}
execute if score @s djzc444_pd.pick_4 matches 6 run data modify storage djzc444_pd:ui menu merge value {s4:"反器材步枪",c4:"aqua"}
execute if score @s djzc444_pd.pick_4 matches 7 run data modify storage djzc444_pd:ui menu merge value {s4:"轨道凝固汽油弹",c4:"red"}
execute if score @s djzc444_pd.pick_4 matches 8 run data modify storage djzc444_pd:ui menu merge value {s4:"解放者外骨骼",c4:"aqua"}
execute if score @s djzc444_pd.pick_4 matches 9 run data modify storage djzc444_pd:ui menu merge value {s4:"机炮",c4:"aqua"}
execute if score @s djzc444_pd.pick_4 matches 10 run data modify storage djzc444_pd:ui menu merge value {s4:"毒气地雷",c4:"green"}
execute if score @s djzc444_pd.pick_4 matches 11 run data modify storage djzc444_pd:ui menu merge value {s4:"矛枪",c4:"aqua"}
execute if score @s djzc444_pd.pick_4 matches 12 run data modify storage djzc444_pd:ui menu merge value {s4:"堡垒坦克歼击车",c4:"aqua"}
execute if score @s djzc444_pd.pick_4 matches 13 run data modify storage djzc444_pd:ui menu merge value {s4:"M-102快速侦察载具",c4:"aqua"}
execute if score @s djzc444_pd.pick_4 matches 14 run data modify storage djzc444_pd:ui menu merge value {s4:"鹈鹕二号空中运输机",c4:"aqua"}
execute if score @s djzc444_pd.pick_4 matches 15 run data modify storage djzc444_pd:ui menu merge value {s4:"轨道激光",c4:"red"}
execute if score @s djzc444_pd.pick_4 matches 16 run data modify storage djzc444_pd:ui menu merge value {s4:"飞鹰扫射",c4:"red"}
execute if score @s djzc444_pd.pick_4 matches 17 run data modify storage djzc444_pd:ui menu merge value {s4:"火焰哨戒炮",c4:"green"}

function djzc444_pd:dialog/loadout_preset_info with storage djzc444_pd:ui menu
