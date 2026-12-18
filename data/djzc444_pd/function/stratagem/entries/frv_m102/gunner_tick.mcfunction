# 车尾 MG-206 重机枪炮手位：常驻 20% 减伤（抗性 I），机枪沿圆形环道 360° 滑动并实时跟随鼠标偏航+俯仰，右键连发
tag @s add pd_frv_crew_cur
tag @s add pd_frv_gunner_cur
scoreboard players add #f_crew djzc444_pd.calc 1
effect give @s minecraft:resistance 1 0 true

# 1) 机枪总成以圆环中心 (^ ^3.38 ^-1.55) 为轴，按炮手水平朝向沿半径 0.85 格圆形环道 360° 滑动，并精确同步炮手鼠标偏航+俯仰角
execute at @e[type=horse,tag=pd_frv_cur,limit=1] rotated ~ 0 positioned ^ ^3.38 ^-1.55 rotated as @s rotated ~ 0 positioned ^ ^ ^0.85 as @e[type=block_display,tag=pd_frv_turret] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id run tp @s ~ ~ ~
execute as @e[type=block_display,tag=pd_frv_turret] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id run data modify entity @s Rotation set from entity @p[tag=pd_frv_gunner_cur] Rotation

# 2) 捕获体同步至炮手视眼前方 1.3 格并开启 response:1b（右键稳定连发）
execute as @e[type=interaction,tag=pd_frv_gctrl] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id run data modify entity @s response set value 1b
execute anchored eyes positioned ^ ^ ^1.3 as @e[type=interaction,tag=pd_frv_gctrl] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id run tp @s ~ ~-0.6 ~

tag @e[type=horse,tag=pd_frv_cur,limit=1] remove pd_trig_hmg
execute as @e[type=interaction,tag=pd_frv_gctrl] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id if data entity @s interaction run tag @e[type=horse,tag=pd_frv_cur,limit=1] add pd_trig_hmg
execute as @e[type=interaction,tag=pd_frv_gctrl] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id if data entity @s interaction run data remove entity @s interaction
execute as @e[type=interaction,tag=pd_frv_gctrl] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id if data entity @s attack run data remove entity @s attack

execute if entity @e[type=horse,tag=pd_frv_cur,tag=pd_trig_hmg] run function djzc444_pd:stratagem/entries/frv_m102/fire_hmg

# 每 5 tick 刷新炮手 HUD
execute if score #clock djzc444_pd.tick20 matches 0 run function djzc444_pd:stratagem/entries/frv_m102/hud_prep
execute if score #clock djzc444_pd.tick20 matches 5 run function djzc444_pd:stratagem/entries/frv_m102/hud_prep
execute if score #clock djzc444_pd.tick20 matches 10 run function djzc444_pd:stratagem/entries/frv_m102/hud_prep
execute if score #clock djzc444_pd.tick20 matches 15 run function djzc444_pd:stratagem/entries/frv_m102/hud_prep
tag @s remove pd_frv_gunner_cur
