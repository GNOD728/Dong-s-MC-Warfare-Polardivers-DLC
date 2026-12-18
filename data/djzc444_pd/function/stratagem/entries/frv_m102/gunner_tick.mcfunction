# 车尾 MG-206 重机枪炮手位：常驻 20% 减伤（抗性 I），左键/右键均可连发 MG-206 重机枪（300 发，10 发/秒）
tag @s add pd_frv_crew_cur
tag @e[type=horse,tag=pd_frv_cur,limit=1] add pd_has_gunner
scoreboard players add #f_crew djzc444_pd.calc 1
effect give @s minecraft:resistance 1 0 true

# 捕获体同步至炮手视眼前方 1.5 格（1.1×1.1，与机甲/堡垒一致，避免视角落入碰撞箱内部）
execute anchored eyes positioned ^ ^ ^1.5 as @e[type=interaction,tag=pd_frv_gctrl] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id run tp @s ~ ~-0.55 ~

tag @e[type=horse,tag=pd_frv_cur,limit=1] remove pd_trig_hmg
execute as @e[type=interaction,tag=pd_frv_gctrl] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id if data entity @s attack run tag @e[type=horse,tag=pd_frv_cur,limit=1] add pd_trig_hmg
execute as @e[type=interaction,tag=pd_frv_gctrl] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id if data entity @s attack run data remove entity @s attack
execute as @e[type=interaction,tag=pd_frv_gctrl] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id if data entity @s interaction run tag @e[type=horse,tag=pd_frv_cur,limit=1] add pd_trig_hmg
execute as @e[type=interaction,tag=pd_frv_gctrl] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id if data entity @s interaction run data remove entity @s interaction

execute if predicate djzc444_pd:input_jump run tag @e[type=horse,tag=pd_frv_cur,limit=1] add pd_trig_hmg
execute if entity @e[type=horse,tag=pd_frv_cur,tag=pd_trig_hmg] run function djzc444_pd:stratagem/entries/frv_m102/fire_hmg

# 每 5 tick 刷新炮手 HUD
execute if score #clock djzc444_pd.tick20 matches 0 run function djzc444_pd:stratagem/entries/frv_m102/hud_prep
execute if score #clock djzc444_pd.tick20 matches 5 run function djzc444_pd:stratagem/entries/frv_m102/hud_prep
execute if score #clock djzc444_pd.tick20 matches 10 run function djzc444_pd:stratagem/entries/frv_m102/hud_prep
execute if score #clock djzc444_pd.tick20 matches 15 run function djzc444_pd:stratagem/entries/frv_m102/hud_prep
