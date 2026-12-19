# 鹈鹕二号机长位每 tick 驱动（@s = 机长玩家）：
# 空格 = 垂直起飞/爬升 (+6 m/s) ｜ W/S + 视角俯仰 = 前飞 12m/s / 倒飞 6m/s + 抬头爬升/低头下降 ｜ A/D = 转向 ｜ 干扰弹全自动拦截
tag @s add pd_in_mech
tag @s add pd_in_pelican
effect give @s minecraft:resistance 2 4 true

# 同步归属与防空锁定信标阵营（CT/T）
scoreboard players operation @e[type=horse,tag=pd_pelican_cur,limit=1] djzc444_pd.owner = @s djzc444_pd.uid
execute if entity @s[team=CT] run scoreboard players set @e[type=horse,tag=pd_pelican_cur,limit=1] djzc444_pd.team 1
execute if entity @s[team=T] run scoreboard players set @e[type=horse,tag=pd_pelican_cur,limit=1] djzc444_pd.team 2
execute if entity @s[team=CT] as @e[type=armor_stand,tag=pd_pelican_lock] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id run team join CT @s
execute if entity @s[team=T] as @e[type=armor_stand,tag=pd_pelican_lock] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id run team join T @s

# A / D 平滑慢速偏航转向（35°/s ≈ 1.75°/tick）
execute if predicate djzc444_pd:input_a as @e[type=horse,tag=pd_pelican_cur,limit=1] at @s run tp @s ~ ~ ~ ~-1.75 0
execute if predicate djzc444_pd:input_d as @e[type=horse,tag=pd_pelican_cur,limit=1] at @s run tp @s ~ ~ ~ ~1.75 0

# 空格：垂直起飞 / 爬升（+0.30 格/tick = +6 m/s，上限 Y=125）
execute if predicate djzc444_pd:input_jump as @e[type=horse,tag=pd_pelican_cur,limit=1] at @s if entity @s[y=..125] run tp @s ~ ~0.3 ~

# W / S 水平推进（12 m/s 前飞 / 6 m/s 倒飞）+ 方案 A 俯仰升降（未按空格时由视角俯仰控制爬升/悬停/下降）
execute if predicate djzc444_pd:input_w as @e[type=horse,tag=pd_pelican_cur,limit=1] at @s rotated ~ 0 positioned ^ ^ ^0.6 if block ~ ~0.6 ~ #minecraft:replaceable run tp @s ~ ~ ~
execute if predicate djzc444_pd:input_backward as @e[type=horse,tag=pd_pelican_cur,limit=1] at @s rotated ~ 0 positioned ^ ^ ^-0.3 if block ~ ~0.6 ~ #minecraft:replaceable run tp @s ~ ~ ~
execute unless predicate djzc444_pd:input_jump if predicate djzc444_pd:input_w if entity @s[x_rotation=..-15] as @e[type=horse,tag=pd_pelican_cur,limit=1] at @s if entity @s[y=..125] run tp @s ~ ~0.3 ~
execute unless predicate djzc444_pd:input_jump if predicate djzc444_pd:input_w if entity @s[x_rotation=15..] as @e[type=horse,tag=pd_pelican_cur,limit=1] at @s if block ~ ~-0.45 ~ #minecraft:replaceable run tp @s ~ ~-0.3 ~
execute unless predicate djzc444_pd:input_jump if predicate djzc444_pd:input_backward if entity @s[x_rotation=..-15] as @e[type=horse,tag=pd_pelican_cur,limit=1] at @s if entity @s[y=..125] run tp @s ~ ~0.3 ~
execute unless predicate djzc444_pd:input_jump if predicate djzc444_pd:input_backward if entity @s[x_rotation=15..] as @e[type=horse,tag=pd_pelican_cur,limit=1] at @s if block ~ ~-0.45 ~ #minecraft:replaceable run tp @s ~ ~-0.3 ~

# 每 5 tick 刷新机长仪表盘 HUD
execute if score #clock djzc444_pd.tick20 matches 0 run function djzc444_pd:stratagem/entries/pelican_transport/hud_prep
execute if score #clock djzc444_pd.tick20 matches 5 run function djzc444_pd:stratagem/entries/pelican_transport/hud_prep
execute if score #clock djzc444_pd.tick20 matches 10 run function djzc444_pd:stratagem/entries/pelican_transport/hud_prep
execute if score #clock djzc444_pd.tick20 matches 15 run function djzc444_pd:stratagem/entries/pelican_transport/hud_prep
