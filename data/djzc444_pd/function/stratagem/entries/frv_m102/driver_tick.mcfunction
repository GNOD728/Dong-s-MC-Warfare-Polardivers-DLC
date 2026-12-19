# M-102 主驾驶位每 tick 驱动（@s = 主驾驶玩家）
# 车厢内 40% 减伤（抗性 II）；状态切换式倒车速度补偿（平时 0 次 attribute 写入，彻底不抽搐）；空格鸣笛
tag @s add pd_frv_crew_cur
effect give @s minecraft:resistance 1 1 true

scoreboard players operation @e[type=horse,tag=pd_frv_cur,limit=1] djzc444_pd.owner = @s djzc444_pd.uid
execute if entity @s[team=CT] run scoreboard players set @e[type=horse,tag=pd_frv_cur,limit=1] djzc444_pd.team 1
execute if entity @s[team=T] run scoreboard players set @e[type=horse,tag=pd_frv_cur,limit=1] djzc444_pd.team 2
execute if entity @s[team=] run scoreboard players set @e[type=horse,tag=pd_frv_cur,limit=1] djzc444_pd.team 0
execute if entity @s[team=CT] as @e[type=armor_stand,tag=pd_mech_lock] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id run team join CT @s
execute if entity @s[team=T] as @e[type=armor_stand,tag=pd_mech_lock] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id run team join T @s
execute if entity @s[team=] as @e[type=armor_stand,tag=pd_mech_lock] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id run team leave @s

# 仅在按下/松开 S 键切换挡位瞬间改一次 movement_speed（20 m/s 前进 / ~15 m/s 倒车）
execute if predicate djzc444_pd:input_backward as @e[type=horse,tag=pd_frv_cur,tag=!pd_frv_rev,limit=1] run attribute @s minecraft:movement_speed base set 1.425
execute if predicate djzc444_pd:input_backward run tag @e[type=horse,tag=pd_frv_cur,limit=1] add pd_frv_rev
execute unless predicate djzc444_pd:input_backward as @e[type=horse,tag=pd_frv_cur,tag=pd_frv_rev,limit=1] run attribute @s minecraft:movement_speed base set 0.475
execute unless predicate djzc444_pd:input_backward run tag @e[type=horse,tag=pd_frv_cur,limit=1] remove pd_frv_rev

# 空格鸣笛（15 tick 间隔）
execute if predicate djzc444_pd:input_jump if score @e[type=horse,tag=pd_frv_cur,limit=1] djzc444_pd.m_cdl matches 0 run playsound minecraft:item.goat_horn.sound.1 master @a[distance=..48] ~ ~1.5 ~ 0.8 0.75
execute if predicate djzc444_pd:input_jump if score @e[type=horse,tag=pd_frv_cur,limit=1] djzc444_pd.m_cdl matches 0 run scoreboard players set @e[type=horse,tag=pd_frv_cur,limit=1] djzc444_pd.m_cdl 15

# 每 5 tick 刷新仪表盘 HUD
execute if score #clock djzc444_pd.tick20 matches 0 run function djzc444_pd:stratagem/entries/frv_m102/hud_prep
execute if score #clock djzc444_pd.tick20 matches 5 run function djzc444_pd:stratagem/entries/frv_m102/hud_prep
execute if score #clock djzc444_pd.tick20 matches 10 run function djzc444_pd:stratagem/entries/frv_m102/hud_prep
execute if score #clock djzc444_pd.tick20 matches 15 run function djzc444_pd:stratagem/entries/frv_m102/hud_prep
