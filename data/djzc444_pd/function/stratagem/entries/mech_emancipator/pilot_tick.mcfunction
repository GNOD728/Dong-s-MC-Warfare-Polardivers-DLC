# 驾驶员每 tick 驱动（@s = 驾驶机甲的玩家，#cur_mid = 当前机甲 ID，pd_mech_cur = 当前机甲 horse）
tag @s add pd_pilot_cur
tag @s add pd_in_mech
# 机甲舱内完全无敌（抗性提升 V = 100% 全伤害免疫；下机瞬间立刻清除）
effect give @s minecraft:resistance 1 4 true
advancement grant @s only djzc444_pd:polardivers/mech_pilot

# 更新机甲归属与导弹锁定信标阵营（机甲本体保持 pd_mech_nocol 以保留友军火力摧毁，信标同步驾驶员阵营供敌方冬战导弹锁定）
scoreboard players operation @e[type=horse,tag=pd_mech_cur,limit=1] djzc444_pd.owner = @s djzc444_pd.uid
execute if entity @s[team=CT] as @e[type=armor_stand,tag=pd_mech_lock] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id run team join CT @s
execute if entity @s[team=T] as @e[type=armor_stand,tag=pd_mech_lock] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id run team join T @s

# 将左右键交互捕获体同步到驾驶员视眼前方 1.5 格
execute anchored eyes positioned ^ ^ ^1.5 as @e[type=interaction,tag=pd_mech_ctrl] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id run tp @s ~ ~-0.55 ~

# 检测左键 (attack → 左机炮) 与右键 (interaction → 右机炮)
tag @e[type=horse,tag=pd_mech_cur,limit=1] remove pd_trig_l
tag @e[type=horse,tag=pd_mech_cur,limit=1] remove pd_trig_r
execute as @e[type=interaction,tag=pd_mech_ctrl] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id if data entity @s attack on attacker on vehicle if entity @s[type=horse,tag=pd_mech_cur] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id run tag @s add pd_trig_l
execute as @e[type=interaction,tag=pd_mech_ctrl] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id if data entity @s attack run data remove entity @s attack
execute as @e[type=interaction,tag=pd_mech_ctrl] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id if data entity @s interaction on target on vehicle if entity @s[type=horse,tag=pd_mech_cur] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id run tag @s add pd_trig_r
execute as @e[type=interaction,tag=pd_mech_ctrl] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id if data entity @s interaction run data remove entity @s interaction

execute if entity @e[type=horse,tag=pd_mech_cur,tag=pd_trig_l] run function djzc444_pd:stratagem/entries/mech_emancipator/fire_left
execute if entity @e[type=horse,tag=pd_mech_cur,tag=pd_trig_r] run function djzc444_pd:stratagem/entries/mech_emancipator/fire_right

# 倒车速度补偿（兼容双腿/单腿/断腿状态，补偿原版骑马 S 键 0.25x 移速衰减）
execute if predicate djzc444_pd:input_backward as @e[type=horse,tag=pd_mech_cur,limit=1] if score @s djzc444_pd.m_legs matches 2.. run attribute @s minecraft:movement_speed base set 0.34
execute unless predicate djzc444_pd:input_backward as @e[type=horse,tag=pd_mech_cur,limit=1] if score @s djzc444_pd.m_legs matches 2.. run attribute @s minecraft:movement_speed base set 0.102
execute if predicate djzc444_pd:input_backward as @e[type=horse,tag=pd_mech_cur,limit=1] if score @s djzc444_pd.m_legs matches 1 run attribute @s minecraft:movement_speed base set 0.22
execute unless predicate djzc444_pd:input_backward as @e[type=horse,tag=pd_mech_cur,limit=1] if score @s djzc444_pd.m_legs matches 1 run attribute @s minecraft:movement_speed base set 0.0663
execute as @e[type=horse,tag=pd_mech_cur,limit=1] if score @s djzc444_pd.m_legs matches ..0 run attribute @s minecraft:movement_speed base set 0.0

# 每 5 tick 刷新驾驶员机甲仪表盘 ActionBar
execute if score #clock djzc444_pd.tick20 matches 0 run function djzc444_pd:stratagem/entries/mech_emancipator/hud_prep
execute if score #clock djzc444_pd.tick20 matches 5 run function djzc444_pd:stratagem/entries/mech_emancipator/hud_prep
execute if score #clock djzc444_pd.tick20 matches 10 run function djzc444_pd:stratagem/entries/mech_emancipator/hud_prep
execute if score #clock djzc444_pd.tick20 matches 15 run function djzc444_pd:stratagem/entries/mech_emancipator/hud_prep
