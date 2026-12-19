# 鹈鹕-1 机长位每 tick 驱动（@s = 机长玩家）：方案 A（视角俯仰 + W/S，最高水平 12m/s，最高抬升 6m/s，A/D 转向，空格干扰弹）
tag @s add pd_in_mech
tag @s add pd_in_pelican
# 舱内全员 100% 减伤（抗性 V）
effect give @s minecraft:resistance 2 4 true

# 同步归属与防空锁定信标阵营
scoreboard players operation @e[type=horse,tag=pd_pelican_cur,limit=1] djzc444_pd.owner = @s djzc444_pd.uid
execute if entity @s[team=CT] run scoreboard players set @e[type=horse,tag=pd_pelican_cur,limit=1] djzc444_pd.team 1
execute if entity @s[team=T] run scoreboard players set @e[type=horse,tag=pd_pelican_cur,limit=1] djzc444_pd.team 2
execute if entity @s[team=CT] as @e[type=armor_stand,tag=pd_pelican_lock] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id run team join CT @s
execute if entity @s[team=T] as @e[type=armor_stand,tag=pd_pelican_lock] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id run team join T @s

# A / D 平滑慢速偏航转向（35°/s ≈ 1.75°/tick）
execute if predicate djzc444_pd:input_a as @e[type=horse,tag=pd_pelican_cur,limit=1] at @s run tp @s ~ ~ ~ ~-1.75 0
execute if predicate djzc444_pd:input_d as @e[type=horse,tag=pd_pelican_cur,limit=1] at @s run tp @s ~ ~ ~ ~1.75 0

# 方案 A 飞行速度：W = 0.60 格/tick (12 m/s)，S = -0.30 格/tick (-6 m/s)
# 视角俯仰控制升降（上限 Y=125，地面自动挡停）：
#   抬头 x_rotation <= -15 : +0.30 格/tick (+6 m/s)
#   平视 -15..15           :  0.00 (悬停)
#   低头 x_rotation >=  15 : -0.30 格/tick (-6 m/s)
execute if predicate djzc444_pd:input_w if entity @s[x_rotation=..-15] as @e[type=horse,tag=pd_pelican_cur,limit=1] at @s rotated ~ 0 positioned ^ ^0.3 ^0.6 if entity @s[y=..125] if block ~ ~ ~ #minecraft:replaceable run tp @s ~ ~ ~
execute if predicate djzc444_pd:input_w if entity @s[x_rotation=-14.9..14.9] as @e[type=horse,tag=pd_pelican_cur,limit=1] at @s rotated ~ 0 positioned ^ ^ ^0.6 if block ~ ~ ~ #minecraft:replaceable run tp @s ~ ~ ~
execute if predicate djzc444_pd:input_w if entity @s[x_rotation=15..] as @e[type=horse,tag=pd_pelican_cur,limit=1] at @s rotated ~ 0 positioned ^ ^-0.3 ^0.6 if block ~ ~-0.35 ~ #minecraft:replaceable run tp @s ~ ~ ~

execute if predicate djzc444_pd:input_backward if entity @s[x_rotation=..-15] as @e[type=horse,tag=pd_pelican_cur,limit=1] at @s rotated ~ 0 positioned ^ ^0.3 ^-0.3 if entity @s[y=..125] if block ~ ~ ~ #minecraft:replaceable run tp @s ~ ~ ~
execute if predicate djzc444_pd:input_backward if entity @s[x_rotation=-14.9..14.9] as @e[type=horse,tag=pd_pelican_cur,limit=1] at @s rotated ~ 0 positioned ^ ^ ^-0.3 if block ~ ~ ~ #minecraft:replaceable run tp @s ~ ~ ~
execute if predicate djzc444_pd:input_backward if entity @s[x_rotation=15..] as @e[type=horse,tag=pd_pelican_cur,limit=1] at @s rotated ~ 0 positioned ^ ^-0.3 ^-0.3 if block ~ ~-0.35 ~ #minecraft:replaceable run tp @s ~ ~ ~

# 空格释放干扰弹（冬季战场同款 decoy 干扰鸡群）
execute if predicate djzc444_pd:input_jump run function djzc444_pd:stratagem/entries/pelican_transport/fire_flares

# 每 5 tick 刷新机长仪表盘 HUD
execute if score #clock djzc444_pd.tick20 matches 0 run function djzc444_pd:stratagem/entries/pelican_transport/hud_prep
execute if score #clock djzc444_pd.tick20 matches 5 run function djzc444_pd:stratagem/entries/pelican_transport/hud_prep
execute if score #clock djzc444_pd.tick20 matches 10 run function djzc444_pd:stratagem/entries/pelican_transport/hud_prep
execute if score #clock djzc444_pd.tick20 matches 15 run function djzc444_pd:stratagem/entries/pelican_transport/hud_prep