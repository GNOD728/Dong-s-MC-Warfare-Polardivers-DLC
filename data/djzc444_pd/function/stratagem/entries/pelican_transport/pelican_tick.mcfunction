# 鹈鹕二号空中运输机每 tick 驱动（运行于原生飞行主体 minecraft:happy_ghast 上）
tag @s add pd_pelican_cur
scoreboard players operation #cur_mid djzc444_pd.mech_id = @s djzc444_pd.mech_id
scoreboard players remove @s[scores={djzc444_pd.m_cdl=1..}] djzc444_pd.m_cdl 1
scoreboard players remove @s[scores={djzc444_pd.m_cdr=1..}] djzc444_pd.m_cdr 1
scoreboard players remove @s[scores={djzc444_pd.m_stomp=1..}] djzc444_pd.m_stomp 1
execute if score @s djzc444_pd.m_cdl matches 0 if score @s djzc444_pd.m_flags matches ..0 run scoreboard players set @s djzc444_pd.m_flags 1
execute if score debug djzc.option matches 1 run scoreboard players set @s djzc444_pd.m_flags 1

# 兜底永久隐身 + 挽具/马鞍不可取下
effect give @s minecraft:invisibility 5 0 true
execute as @e[type=villager,tag=pd_pelican_hb] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id run effect give @s minecraft:invisibility 5 0 true
execute as @e[type=mule,tag=pd_pelican_sub] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id run effect give @s minecraft:invisibility 5 0 true
execute unless items entity @s armor.body minecraft:black_harness run item replace entity @s armor.body with minecraft:black_harness[minecraft:enchantments={"minecraft:binding_curse":1},minecraft:custom_data={tags:["pd_pelican_harness"]}]
execute as @e[type=mule,tag=pd_pelican_sub] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id unless items entity @s saddle minecraft:saddle run item replace entity @s saddle with minecraft:saddle[minecraft:equippable={slot:"saddle"},minecraft:enchantments={"minecraft:binding_curse":1},minecraft:custom_data={tags:["pd_pelican_saddle"]}]
clear @a minecraft:black_harness[minecraft:custom_data={tags:["pd_pelican_harness"]}]
clear @a minecraft:saddle[minecraft:custom_data={tags:["pd_pelican_saddle"]}]

# 0) 垂直降落进场阶段
execute if entity @s[tag=pd_pelican_fly_dropping] run function djzc444_pd:stratagem/entries/pelican_transport/drop_step

# 1) 统计 5 人机组
tag @s remove pd_has_pilot
scoreboard players set #p_crew djzc444_pd.calc 0
execute on passengers if entity @s[type=player] run tag @e[type=minecraft:happy_ghast,tag=pd_pelican_cur,limit=1] add pd_has_pilot
execute if entity @s[tag=pd_has_pilot] run scoreboard players add #p_crew djzc444_pd.calc 1
execute as @e[type=mule,tag=pd_pelican_sub] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id on passengers if entity @s[type=player] run scoreboard players add #p_crew djzc444_pd.calc 1

# 1.5) 无人驾驶时：机头全向交互体响应右键直接上驾驶位（从机头前后左右右键皆可）
execute if entity @s[tag=!pd_pelican_fly_dropping,tag=!pd_has_pilot] as @e[type=interaction,tag=pd_pelican_board] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id if data entity @s interaction on target run ride @s mount @e[type=minecraft:happy_ghast,tag=pd_pelican_cur,limit=1]
execute as @e[type=interaction,tag=pd_pelican_board] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id if data entity @s interaction run data remove entity @s interaction
execute if entity @s[tag=pd_has_pilot] positioned ~ ~8.0 ~ as @e[type=interaction,tag=pd_pelican_board] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id run tp @s ~ ~ ~

# 2) 状态切换式修改 NoAI / Invulnerable（有人驾驶开启快乐恶魂原生3D飞行，无人悬停不动不乱飞，零抽搐）
execute if entity @s[tag=!pd_pelican_fly_dropping,tag=pd_has_pilot,tag=!pd_pelican_driven] run data modify entity @s NoAI set value 0b
execute if entity @s[tag=!pd_pelican_fly_dropping,tag=pd_has_pilot,tag=!pd_pelican_driven] run data modify entity @s Invulnerable set value 1b
execute if entity @s[tag=!pd_pelican_fly_dropping,tag=pd_has_pilot,tag=!pd_pelican_driven] run tag @s add pd_pelican_driven
execute if entity @s[tag=!pd_pelican_fly_dropping,tag=!pd_has_pilot,tag=pd_pelican_driven] run data modify entity @s NoAI set value 1b
execute if entity @s[tag=!pd_pelican_fly_dropping,tag=!pd_has_pilot,tag=pd_pelican_driven] run data modify entity @s Invulnerable set value 0b
execute if entity @s[tag=!pd_pelican_fly_dropping,tag=!pd_has_pilot,tag=pd_pelican_driven] run effect clear @s minecraft:levitation
execute if entity @s[tag=!pd_pelican_fly_dropping,tag=!pd_has_pilot,tag=pd_pelican_driven] run tag @s remove pd_pelican_driven
# 无人驾驶时保持中立（team=0 且锁定信标退队）；只有机长驾驶时才归属对应阵营
execute if entity @s[tag=!pd_has_pilot] run scoreboard players set @s djzc444_pd.team 0
execute if entity @s[tag=!pd_has_pilot] as @e[type=armor_stand,tag=pd_pelican_lock] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id run team leave @s

# 3) 堡垒同款慢速水平转向阻尼（0.1° 精度，上限 2.5°/tick = 50°/秒）
scoreboard players add @s djzc444_pd.orient 0
execute if entity @s[tag=pd_has_pilot,tag=!pd_pelican_fly_dropping] store result score #tgt_yaw djzc444_pd.calc run data get entity @s Rotation[0] 10
execute if entity @s[tag=pd_has_pilot,tag=!pd_pelican_fly_dropping] run scoreboard players operation #dyaw djzc444_pd.calc = #tgt_yaw djzc444_pd.calc
execute if entity @s[tag=pd_has_pilot,tag=!pd_pelican_fly_dropping] run scoreboard players operation #dyaw djzc444_pd.calc -= @s djzc444_pd.orient
execute if entity @s[tag=pd_has_pilot,tag=!pd_pelican_fly_dropping] if score #dyaw djzc444_pd.calc matches 1801.. run scoreboard players remove #dyaw djzc444_pd.calc 3600
execute if entity @s[tag=pd_has_pilot,tag=!pd_pelican_fly_dropping] if score #dyaw djzc444_pd.calc matches ..-1801 run scoreboard players add #dyaw djzc444_pd.calc 3600
execute if entity @s[tag=pd_has_pilot,tag=!pd_pelican_fly_dropping] if score #dyaw djzc444_pd.calc matches 1801.. run scoreboard players remove #dyaw djzc444_pd.calc 3600
execute if entity @s[tag=pd_has_pilot,tag=!pd_pelican_fly_dropping] if score #dyaw djzc444_pd.calc matches ..-1801 run scoreboard players add #dyaw djzc444_pd.calc 3600
execute if entity @s[tag=pd_has_pilot,tag=!pd_pelican_fly_dropping] if score #dyaw djzc444_pd.calc matches 26.. run scoreboard players set #dyaw djzc444_pd.calc 25
execute if entity @s[tag=pd_has_pilot,tag=!pd_pelican_fly_dropping] if score #dyaw djzc444_pd.calc matches ..-26 run scoreboard players set #dyaw djzc444_pd.calc -25
execute if entity @s[tag=pd_has_pilot,tag=!pd_pelican_fly_dropping] run scoreboard players operation @s djzc444_pd.orient += #dyaw djzc444_pd.calc
execute if score @s djzc444_pd.orient matches 1801.. run scoreboard players remove @s djzc444_pd.orient 3600
execute if score @s djzc444_pd.orient matches ..-1801 run scoreboard players add @s djzc444_pd.orient 3600

# 4) 驱动机长位与 4 名后舱乘员
execute if entity @s[tag=!pd_pelican_fly_dropping] on passengers if entity @s[type=player] at @s run function djzc444_pd:stratagem/entries/pelican_transport/pilot_tick
execute as @e[type=mule,tag=pd_pelican_sub] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id on passengers if entity @s[type=player] at @s run function djzc444_pd:stratagem/entries/pelican_transport/pass_tick

# 5) 按阻尼后朝向同步 3D 模型、机鼻炮塔、4 个后舱座椅、2 个中继受击箱、防空锁定信标与尾焰
data modify storage djzc444_pd:stratagem p_rot set value {yaw:0.0f}
execute store result storage djzc444_pd:stratagem p_rot.yaw float 0.1 run scoreboard players get @s djzc444_pd.orient
function djzc444_pd:stratagem/entries/pelican_transport/sync_hull with storage djzc444_pd:stratagem p_rot

# 6) 转发中继受击箱伤害至 400 HP 主血池
execute as @e[type=villager,tag=pd_pelican_hb] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id run function djzc444_pd:stratagem/entries/pelican_transport/relay_hb

# 7) 机鼻自动机炮 + 自动干扰弹拦截检测（落地后激活）
execute if entity @s[tag=!pd_pelican_fly_dropping] at @s run function djzc444_pd:stratagem/entries/pelican_transport/auto_cannon
execute if entity @s[tag=!pd_pelican_fly_dropping] at @s run function djzc444_pd:stratagem/entries/pelican_transport/fire_flares

# 低血量（<130 HP）冒黑烟火星
execute store result score #php djzc444_pd.calc run data get entity @s Health 1
execute if score #php djzc444_pd.calc matches ..130 if score #clock djzc444_pd.tick20 matches 0 rotated ~ 0 run particle minecraft:campfire_cosy_smoke ^ ^2.2 ^-3.2 1.2 0.3 1.5 0.03 6 force
execute if score #php djzc444_pd.calc matches ..130 if score #clock djzc444_pd.tick20 matches 10 rotated ~ 0 run particle minecraft:lava ^ ^1.8 ^-2.6 0.8 0.2 1.0 0.02 4 force

tag @s remove pd_has_pilot
tag @s remove pd_pelican_cur
