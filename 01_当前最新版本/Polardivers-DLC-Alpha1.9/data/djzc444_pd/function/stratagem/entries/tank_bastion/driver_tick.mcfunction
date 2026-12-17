# 堡垒驾驶员每 tick 驱动（@s = 驾驶员玩家）
# 左键 = 120mm 反坦克主炮（无炮手时由驾驶员沿车头正前方发射）；右键 = 同轴重机枪（始终可由驾驶员射击）
tag @s add pd_bastion_crew_cur
tag @s add pd_in_mech
effect give @s minecraft:resistance 1 4 true

# 更新载具归属与导弹锁定信标阵营
scoreboard players operation @e[type=horse,tag=pd_bastion_cur,limit=1] djzc444_pd.owner = @s djzc444_pd.uid
execute if entity @s[team=CT] as @e[type=armor_stand,tag=pd_mech_lock] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id run team join CT @s
execute if entity @s[team=T] as @e[type=armor_stand,tag=pd_mech_lock] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id run team join T @s

# 将左右键捕获体同步至驾驶员视眼前方 1.5 格
execute anchored eyes positioned ^ ^ ^1.5 as @e[type=interaction,tag=pd_bastion_ctrl] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id run tp @s ~ ~-0.55 ~

tag @e[type=horse,tag=pd_bastion_cur,limit=1] remove pd_trig_l
tag @e[type=horse,tag=pd_bastion_cur,limit=1] remove pd_trig_r
execute as @e[type=interaction,tag=pd_bastion_ctrl] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id if data entity @s attack run tag @e[type=horse,tag=pd_bastion_cur,limit=1] add pd_trig_l
execute as @e[type=interaction,tag=pd_bastion_ctrl] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id if data entity @s attack run data remove entity @s attack
execute as @e[type=interaction,tag=pd_bastion_ctrl] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id if data entity @s interaction run tag @e[type=horse,tag=pd_bastion_cur,limit=1] add pd_trig_r
execute as @e[type=interaction,tag=pd_bastion_ctrl] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id if data entity @s interaction run data remove entity @s interaction

# 左键：无炮手时发射 120mm 主炮（沿车体正前方）；有炮手时提示主炮由炮手接管
execute if entity @e[type=horse,tag=pd_bastion_cur,tag=pd_trig_l,tag=!pd_has_gunner] run function djzc444_pd:stratagem/entries/tank_bastion/fire_main_driver
execute if entity @e[type=horse,tag=pd_bastion_cur,tag=pd_trig_l,tag=pd_has_gunner] run title @s actionbar {text:"[堡垒] 炮手已就位 · 主炮由炮手左键控制（你可右键同轴机枪）",color:"yellow"}

# 右键：同轴重机枪（5发/s，12伤/发）
execute if entity @e[type=horse,tag=pd_bastion_cur,tag=pd_trig_r] run function djzc444_pd:stratagem/entries/tank_bastion/fire_mg

# 每 5 tick 刷新驾驶员 HUD
execute if score #clock djzc444_pd.tick20 matches 0 run function djzc444_pd:stratagem/entries/tank_bastion/hud_prep
execute if score #clock djzc444_pd.tick20 matches 5 run function djzc444_pd:stratagem/entries/tank_bastion/hud_prep
execute if score #clock djzc444_pd.tick20 matches 10 run function djzc444_pd:stratagem/entries/tank_bastion/hud_prep
execute if score #clock djzc444_pd.tick20 matches 15 run function djzc444_pd:stratagem/entries/tank_bastion/hud_prep
