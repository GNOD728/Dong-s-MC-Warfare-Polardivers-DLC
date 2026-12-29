# 堡垒主驾驶每 tick 驱动（@s = 主驾驶玩家）
# 左键 = 120mm 反坦克主炮 ｜ 右键 = 同轴重机枪（箭矢） ｜ 空格 = 原版冬战地对空导弹（6发）
tag @s add pd_bastion_crew_cur
tag @s add pd_in_mech
effect give @s minecraft:resistance 1 4 true

# 更新载具归属与导弹锁定信标阵营
scoreboard players operation @e[type=horse,tag=pd_bastion_cur,limit=1] djzc444_pd.owner = @s djzc444_pd.uid
execute if entity @s[team=CT] as @e[type=armor_stand,tag=pd_mech_lock] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id run team join CT @s
execute if entity @s[team=T] as @e[type=armor_stand,tag=pd_mech_lock] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id run team join T @s

# 将左右键捕获体同步至驾驶员视眼前方 0.95 格
execute anchored eyes positioned ^ ^ ^0.95 as @e[type=interaction,tag=pd_bastion_ctrl] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id run tp @s ~ ~-0.55 ~

tag @e[type=horse,tag=pd_bastion_cur,limit=1] remove pd_trig_l
tag @e[type=horse,tag=pd_bastion_cur,limit=1] remove pd_trig_r
execute as @e[type=interaction,tag=pd_bastion_ctrl] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id if data entity @s attack on attacker on vehicle if entity @s[type=horse,tag=pd_bastion_cur] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id run tag @s add pd_trig_l
execute as @e[type=interaction,tag=pd_bastion_ctrl] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id if data entity @s attack run data remove entity @s attack
execute as @e[type=interaction,tag=pd_bastion_ctrl] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id if data entity @s interaction on target on vehicle if entity @s[type=horse,tag=pd_bastion_cur] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id run tag @s add pd_trig_r
execute as @e[type=interaction,tag=pd_bastion_ctrl] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id if data entity @s interaction run data remove entity @s interaction

# 左键：120mm 反坦克主炮
execute if entity @e[type=horse,tag=pd_bastion_cur,tag=pd_trig_l] run function djzc444_pd:stratagem/entries/tank_bastion/fire_main_driver

# 右键：同轴重机枪（箭矢）
execute if entity @e[type=horse,tag=pd_bastion_cur,tag=pd_trig_r] run function djzc444_pd:stratagem/entries/tank_bastion/fire_mg

# 倒车速度补偿：原版骑马按 S 后退固定乘以 0.25x，动态提升底盘移速使倒车流畅自然（约前进速度的 85%）
execute if predicate djzc444_pd:input_backward run attribute @e[type=horse,tag=pd_bastion_cur,limit=1] minecraft:movement_speed base set 0.30
execute unless predicate djzc444_pd:input_backward run attribute @e[type=horse,tag=pd_bastion_cur,limit=1] minecraft:movement_speed base set 0.088

# 空格：发射原版冬季战场「地对空导弹」（6 发备弹）
execute if predicate djzc444_pd:input_jump run function djzc444_pd:stratagem/entries/tank_bastion/fire_sam

# 每 5 tick 刷新主驾驶 HUD
execute if score #clock djzc444_pd.tick20 matches 0 run function djzc444_pd:stratagem/entries/tank_bastion/hud_prep
execute if score #clock djzc444_pd.tick20 matches 5 run function djzc444_pd:stratagem/entries/tank_bastion/hud_prep
execute if score #clock djzc444_pd.tick20 matches 10 run function djzc444_pd:stratagem/entries/tank_bastion/hud_prep
execute if score #clock djzc444_pd.tick20 matches 15 run function djzc444_pd:stratagem/entries/tank_bastion/hud_prep
