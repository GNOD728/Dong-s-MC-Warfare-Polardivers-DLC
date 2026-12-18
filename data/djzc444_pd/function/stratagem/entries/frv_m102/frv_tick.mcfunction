# M-102 快速侦察载具（FRV）每 tick 驱动（运行于主体坐骑 horse 上，5人车组：1主驾 + 3车厢乘员 + 1车尾MG-206机枪手）
tag @s add pd_frv_cur
scoreboard players operation #cur_mid djzc444_pd.mech_id = @s djzc444_pd.mech_id
scoreboard players remove @s[scores={djzc444_pd.m_cdl=1..}] djzc444_pd.m_cdl 1
scoreboard players remove @s[scores={djzc444_pd.m_cdr=1..}] djzc444_pd.m_cdr 1
scoreboard players remove @s[scores={djzc444_pd.m_stomp=1..}] djzc444_pd.m_stomp 1

# 兜底永久隐身 + 驾驶座高度 0.82 + 3 格越野翻越高度 + 马鞍不可取下
attribute @s minecraft:scale base set 0.82
attribute @s minecraft:step_height base set 3.1
effect give @s minecraft:invisibility 5 0 true
execute as @e[type=villager,tag=pd_frv_hb] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id run effect give @s minecraft:invisibility 5 0 true
execute as @e[type=mule,tag=pd_frv_sub] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id run effect give @s minecraft:invisibility 5 0 true
execute unless items entity @s saddle minecraft:saddle run item replace entity @s saddle with minecraft:saddle[minecraft:equippable={slot:"saddle"},minecraft:enchantments={"minecraft:binding_curse":1},minecraft:custom_data={tags:["pd_frv_saddle"]}]
execute as @e[type=mule,tag=pd_frv_sub] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id unless items entity @s saddle minecraft:saddle run item replace entity @s saddle with minecraft:saddle[minecraft:equippable={slot:"saddle"},minecraft:enchantments={"minecraft:binding_curse":1},minecraft:custom_data={tags:["pd_frv_saddle"]}]
clear @a minecraft:saddle[minecraft:custom_data={tags:["pd_frv_saddle"]}]

# 0) 离地 5 格垂直空投阶段
execute if entity @s[tag=pd_frv_dropping] run function djzc444_pd:stratagem/entries/frv_m102/drop_step

# 1) 统计 5 人车组并检测 3 名车厢乘员探头状态 + 车尾机枪手状态
tag @s remove pd_has_driver
tag @s remove pd_has_gunner
tag @s remove pd_p1_peek
tag @s remove pd_p2_peek
tag @s remove pd_p3_peek
scoreboard players set #f_crew djzc444_pd.calc 0
execute on passengers if entity @s[type=player] run tag @e[type=horse,tag=pd_frv_cur,limit=1] add pd_has_driver
execute if entity @s[tag=pd_has_driver] run scoreboard players add #f_crew djzc444_pd.calc 1

execute as @e[type=mule,tag=pd_frv_p1] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id on passengers if entity @s[type=player] at @s run function djzc444_pd:stratagem/entries/frv_m102/pass_p1_tick
execute as @e[type=mule,tag=pd_frv_p2] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id on passengers if entity @s[type=player] at @s run function djzc444_pd:stratagem/entries/frv_m102/pass_p2_tick
execute as @e[type=mule,tag=pd_frv_p3] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id on passengers if entity @s[type=player] at @s run function djzc444_pd:stratagem/entries/frv_m102/pass_p3_tick

# 检测车尾炮手是否有人（决定炮手座自动切换：无人=车尾货箱大尺寸易上车；有人=升至圆环中心 360° 射击）
execute as @e[type=mule,tag=pd_frv_gunner] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id on passengers if entity @s[type=player] run tag @e[type=horse,tag=pd_frv_cur,limit=1] add pd_has_gunner

# 2) 同步 3D 模型（teleport_duration:1 零滞后）、4 个副座（含探头位移与动态易登车炮手位）、前/后中继受击箱与导弹锁定信标
execute as @e[type=block_display,tag=pd_frv_part,tag=pd_frv_td2] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id run data modify entity @s teleport_duration set value 1
tag @e[type=block_display,tag=pd_frv_part,tag=pd_frv_td2] remove pd_frv_td2
execute rotated ~ 0 as @e[type=block_display,tag=pd_frv_part] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id run tp @s ~ ~ ~ ~ 0
execute if entity @s[tag=!pd_p1_peek] rotated ~ 0 positioned ^-1.05 ^ ^0.45 as @e[type=mule,tag=pd_frv_p1] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id run tp @s ~ ~ ~ ~ 0
execute if entity @s[tag=pd_p1_peek] rotated ~ 0 positioned ^-1.75 ^0.55 ^0.45 as @e[type=mule,tag=pd_frv_p1] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id run tp @s ~ ~ ~ ~ 0
execute if entity @s[tag=!pd_p2_peek] rotated ~ 0 positioned ^1.05 ^ ^-0.95 as @e[type=mule,tag=pd_frv_p2] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id run tp @s ~ ~ ~ ~ 0
execute if entity @s[tag=pd_p2_peek] rotated ~ 0 positioned ^1.75 ^0.55 ^-0.95 as @e[type=mule,tag=pd_frv_p2] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id run tp @s ~ ~ ~ ~ 0
execute if entity @s[tag=!pd_p3_peek] rotated ~ 0 positioned ^-1.05 ^ ^-0.95 as @e[type=mule,tag=pd_frv_p3] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id run tp @s ~ ~ ~ ~ 0
execute if entity @s[tag=pd_p3_peek] rotated ~ 0 positioned ^-1.75 ^0.55 ^-0.95 as @e[type=mule,tag=pd_frv_p3] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id run tp @s ~ ~ ~ ~ 0
execute if entity @s[tag=pd_has_gunner] as @e[type=mule,tag=pd_frv_gunner] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id run attribute @s minecraft:scale base set 0.5
execute if entity @s[tag=pd_has_gunner] rotated ~ 0 positioned ^ ^2.98 ^-1.55 as @e[type=mule,tag=pd_frv_gunner] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id run tp @s ~ ~ ~ ~ 0
execute if entity @s[tag=!pd_has_gunner] as @e[type=mule,tag=pd_frv_gunner] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id run attribute @s minecraft:scale base set 1.4
execute if entity @s[tag=!pd_has_gunner] rotated ~ 0 positioned ^ ^1.35 ^-2.35 as @e[type=mule,tag=pd_frv_gunner] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id run tp @s ~ ~ ~ ~ 0
execute rotated ~ 0 positioned ^ ^0.4 ^1.8 as @e[type=villager,tag=pd_frv_hb_f] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id run tp @s ~ ~ ~
execute rotated ~ 0 positioned ^ ^0.4 ^-1.4 as @e[type=villager,tag=pd_frv_hb_r] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id run tp @s ~ ~ ~
execute positioned ~ ~1.8 ~ as @e[type=armor_stand,tag=pd_mech_lock] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id run tp @s ~ ~ ~
execute as @e[type=armor_stand,tag=pd_mech_lock] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id run data modify entity @s OnGround set value 1b

# 3) 转发前/后中继受击箱伤害至 320 HP 主血池（零马匹受惊停滞）
execute as @e[type=villager,tag=pd_frv_hb] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id run function djzc444_pd:stratagem/entries/frv_m102/relay_hb

# 4) 有人驾驶时解锁 NoAI + 开启底盘 Invulnerable；无人驾驶时锁定 NoAI 且无遮挡登车
execute if entity @s[tag=!pd_frv_dropping,tag=pd_has_driver] run data modify entity @s NoAI set value 0b
execute if entity @s[tag=!pd_frv_dropping,tag=!pd_has_driver] run data modify entity @s NoAI set value 1b
execute if entity @s[tag=pd_has_driver] run data modify entity @s Invulnerable set value 1b
execute if entity @s[tag=!pd_has_driver] run data modify entity @s Invulnerable set value 0b
execute if entity @s[tag=!pd_has_driver] run attribute @s minecraft:movement_speed base set 0.475

# 驱动主驾驶位与车尾机枪手位（在炮手座坐标同步之后驱动，确保捕获体零偏移）
execute as @e[type=mule,tag=pd_frv_gunner] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id on passengers if entity @s[type=player] at @s run function djzc444_pd:stratagem/entries/frv_m102/gunner_tick
execute on passengers if entity @s[type=player] at @s run function djzc444_pd:stratagem/entries/frv_m102/driver_tick
execute if entity @s[tag=!pd_has_gunner] rotated ~ 0 positioned ^ ^3.38 ^-0.70 as @e[type=block_display,tag=pd_frv_turret] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id run tp @s ~ ~ ~ ~ 0
execute if entity @s[tag=!pd_has_gunner] as @e[type=block_display,tag=pd_frv_turret] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id run data modify entity @s Rotation[0] set from entity @e[type=horse,tag=pd_frv_cur,limit=1] Rotation[0]
execute if entity @s[tag=!pd_has_gunner] as @e[type=block_display,tag=pd_frv_turret] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id run data modify entity @s Rotation[1] set value 0.0f
execute if entity @s[tag=!pd_has_gunner] positioned ~ ~6.0 ~ as @e[type=interaction,tag=pd_frv_gctrl] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id run tp @s ~ ~ ~

# 5) 高速撞击伤害（仅有人驾驶且移动时，对车头 2.8 格内非乘员实体造成 20 穿盾撞击伤害）
execute if entity @s[tag=pd_has_driver,tag=!pd_frv_dropping] if predicate djzc444_pd:mech_moving if score @s djzc444_pd.m_stomp matches 0 run function djzc444_pd:stratagem/entries/frv_m102/ram

# 低血量（<110 HP）引擎盖冒黑烟火星
execute store result score #fhp djzc444_pd.calc run data get entity @s Health 1
execute if score #fhp djzc444_pd.calc matches ..110 if score #clock djzc444_pd.tick20 matches 0 rotated ~ 0 run particle minecraft:campfire_cosy_smoke ^ ^1.8 ^2.1 0.45 0.2 0.45 0.03 5 force
execute if score #fhp djzc444_pd.calc matches ..110 if score #clock djzc444_pd.tick20 matches 10 rotated ~ 0 run particle minecraft:lava ^ ^1.7 ^2.1 0.35 0.15 0.35 0.02 3 force

tag @a remove pd_frv_crew_cur
tag @s remove pd_has_driver
tag @s remove pd_has_gunner
tag @s remove pd_p1_peek
tag @s remove pd_p2_peek
tag @s remove pd_p3_peek
tag @s remove pd_frv_cur
