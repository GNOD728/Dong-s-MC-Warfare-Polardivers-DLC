# 鹈鹕二号空中运输机每 tick 驱动（运行于原生飞行主体 minecraft:happy_ghast 上）
tag @s add pd_pelican_cur
scoreboard players operation #cur_mid djzc444_pd.mech_id = @s djzc444_pd.mech_id
scoreboard players remove @s[scores={djzc444_pd.m_cdl=1..}] djzc444_pd.m_cdl 1
scoreboard players remove @s[scores={djzc444_pd.m_cdr=1..}] djzc444_pd.m_cdr 1
scoreboard players remove @s[scores={djzc444_pd.m_stomp=1..}] djzc444_pd.m_stomp 1
execute if score @s djzc444_pd.m_cdl matches 0 if score @s djzc444_pd.m_flags matches ..1 run scoreboard players set @s djzc444_pd.m_flags 2
execute if score debug djzc.option matches 1 run scoreboard players set @s djzc444_pd.m_flags 2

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
execute if entity @s[tag=!pd_pelican_fly_dropping,tag=!pd_has_pilot] rotated ~ 0 positioned ^ ^ ^0.8 as @e[type=interaction,tag=pd_pelican_board] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id run tp @s ~ ~ ~
execute if entity @s[tag=!pd_pelican_fly_dropping,tag=!pd_has_pilot] as @e[type=interaction,tag=pd_pelican_board] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id if data entity @s interaction on target run ride @s mount @e[type=minecraft:happy_ghast,tag=pd_pelican_cur,limit=1]
execute as @e[type=interaction,tag=pd_pelican_board] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id if data entity @s interaction run data remove entity @s interaction
execute if entity @s[tag=pd_has_pilot] positioned ~ ~8.0 ~ as @e[type=interaction,tag=pd_pelican_board] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id run tp @s ~ ~ ~

# 2) 状态切换式修改 NoAI / Invulnerable（有人驾驶开启快乐恶魂原生3D飞行，无人悬停不动不乱飞，零抽搐）
execute if entity @s[tag=!pd_pelican_fly_dropping,tag=pd_has_pilot,tag=!pd_pelican_driven] run data modify entity @s NoAI set value 0b
execute if entity @s[tag=!pd_pelican_fly_dropping,tag=pd_has_pilot,tag=!pd_pelican_driven] run data modify entity @s Invulnerable set value 1b
execute if entity @s[tag=!pd_pelican_fly_dropping,tag=pd_has_pilot,tag=!pd_pelican_driven] run tag @s add pd_pelican_driven
execute if entity @s[tag=!pd_pelican_fly_dropping,tag=!pd_has_pilot,tag=pd_pelican_driven] run data modify entity @s NoAI set value 1b
execute if entity @s[tag=!pd_pelican_fly_dropping,tag=!pd_has_pilot,tag=pd_pelican_driven] run data modify entity @s Invulnerable set value 0b
execute if entity @s[tag=!pd_pelican_fly_dropping,tag=!pd_has_pilot,tag=pd_pelican_driven] run tag @s remove pd_pelican_driven

# 3) 驱动机长位与 4 名后舱乘员
execute if entity @s[tag=!pd_pelican_fly_dropping] on passengers if entity @s[type=player] at @s run function djzc444_pd:stratagem/entries/pelican_transport/pilot_tick
execute as @e[type=mule,tag=pd_pelican_sub] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id on passengers if entity @s[type=player] at @s run function djzc444_pd:stratagem/entries/pelican_transport/pass_tick

# 4) 同步 3D 模型、机鼻炮塔、4 个后舱座椅、2 个中继受击箱、防空锁定信标与清理锚点
execute rotated ~ 0 as @e[type=block_display,tag=pd_pelican_fly_part] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id run tp @s ~ ~ ~ ~ 0
execute rotated ~ 0 positioned ^ ^0.15 ^1.85 as @e[type=block_display,tag=pd_pelican_turret] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id run tp @s ~ ~ ~ ~ 0
execute rotated ~ 0 positioned ^1.25 ^0.35 ^-4.3 as @e[type=mule,tag=pd_pelican_p1] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id run tp @s ~ ~ ~ ~ 0
execute rotated ~ 0 positioned ^-1.25 ^0.35 ^-4.3 as @e[type=mule,tag=pd_pelican_p2] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id run tp @s ~ ~ ~ ~ 0
execute rotated ~ 0 positioned ^1.25 ^0.35 ^-6.3 as @e[type=mule,tag=pd_pelican_p3] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id run tp @s ~ ~ ~ ~ 0
execute rotated ~ 0 positioned ^-1.25 ^0.35 ^-6.3 as @e[type=mule,tag=pd_pelican_p4] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id run tp @s ~ ~ ~ ~ 0
execute rotated ~ 0 positioned ^ ^0.8 ^-0.8 as @e[type=villager,tag=pd_pelican_hb_f] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id run tp @s ~ ~ ~
execute rotated ~ 0 positioned ^ ^0.9 ^-4.8 as @e[type=villager,tag=pd_pelican_hb_r] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id run tp @s ~ ~ ~
execute rotated ~ 0 positioned ^ ^1.8 ^-2.4 as @e[type=armor_stand,tag=pd_pelican_lock] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id run tp @s ~ ~ ~
execute as @e[type=armor_stand,tag=pd_pelican_lock] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id run data modify entity @s OnGround set value 0b
execute positioned ~ ~8.0 ~ as @e[type=interaction,tag=pd_pelican_gctrl] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id run tp @s ~ ~ ~

# 5) 转发中继受击箱伤害至 400 HP 主血池
execute as @e[type=villager,tag=pd_pelican_hb] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id run function djzc444_pd:stratagem/entries/pelican_transport/relay_hb

# 6) 机鼻自动机炮 + 自动干扰弹拦截检测（落地后激活）
execute if entity @s[tag=!pd_pelican_fly_dropping] at @s run function djzc444_pd:stratagem/entries/pelican_transport/auto_cannon
execute if entity @s[tag=!pd_pelican_fly_dropping] at @s run function djzc444_pd:stratagem/entries/pelican_transport/fire_flares

# 7) 推进器火焰粒子
execute if score #clock djzc444_pd.tick20 matches 0 rotated ~ 0 run particle minecraft:soul_fire_flame ^4.55 ^-0.45 ^-2.8 0.3 0.15 0.45 0.03 5 force
execute if score #clock djzc444_pd.tick20 matches 0 rotated ~ 0 run particle minecraft:soul_fire_flame ^-4.55 ^-0.45 ^-2.8 0.3 0.15 0.45 0.03 5 force
execute if score #clock djzc444_pd.tick20 matches 10 rotated ~ 0 run particle minecraft:soul_fire_flame ^3.9 ^0.0 ^-5.85 0.25 0.15 0.3 0.03 4 force
execute if score #clock djzc444_pd.tick20 matches 10 rotated ~ 0 run particle minecraft:soul_fire_flame ^-3.9 ^0.0 ^-5.85 0.25 0.15 0.3 0.03 4 force
execute store result score #php djzc444_pd.calc run data get entity @s Health 1
execute if score #php djzc444_pd.calc matches ..130 if score #clock djzc444_pd.tick20 matches 0 rotated ~ 0 run particle minecraft:campfire_cosy_smoke ^ ^2.2 ^-3.2 1.2 0.3 1.5 0.03 6 force
execute if score #php djzc444_pd.calc matches ..130 if score #clock djzc444_pd.tick20 matches 10 rotated ~ 0 run particle minecraft:lava ^ ^1.8 ^-2.6 0.8 0.2 1.0 0.02 4 force

tag @s remove pd_has_pilot
tag @s remove pd_pelican_cur
