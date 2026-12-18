# M-102 快速侦察载具（FRV）每 tick 驱动（运行于主体坐骑 horse 上，5人车组：1主驾 + 3车厢乘员 + 1车尾MG-206机枪手）
tag @s add pd_frv_cur
scoreboard players operation #cur_mid djzc444_pd.mech_id = @s djzc444_pd.mech_id
scoreboard players remove @s[scores={djzc444_pd.m_cdl=1..}] djzc444_pd.m_cdl 1
scoreboard players remove @s[scores={djzc444_pd.m_cdr=1..}] djzc444_pd.m_cdr 1
scoreboard players remove @s[scores={djzc444_pd.m_stomp=1..}] djzc444_pd.m_stomp 1

# 一次性热更新旧车属性（无人时 scale 1.45 方便主驾登车，仅在上下车瞬间切 0.82，避免每 tick 刷 attribute）
execute if entity @s[tag=!pd_frv_cfg3] run attribute @s minecraft:scale base set 1.45
execute if entity @s[tag=!pd_frv_cfg3] run attribute @s minecraft:step_height base set 3.1
execute if entity @s[tag=!pd_frv_cfg3] run attribute @s minecraft:movement_speed base set 0.475
tag @s add pd_frv_cfg3

# 兜底永久隐身 + 马鞍不可取下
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
execute as @e[type=mule,tag=pd_frv_gunner] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id on passengers if entity @s[type=player] run tag @e[type=horse,tag=pd_frv_cur,limit=1] add pd_has_gunner

# 2) 同步 3D 模型、4 个副座（炮手座仅在状态切换时改 scale）、前/后中继受击箱与导弹锁定信标
execute rotated ~ 0 as @e[type=block_display,tag=pd_frv_part] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id run tp @s ~ ~ ~ ~ 0
execute if entity @s[tag=!pd_p1_peek] rotated ~ 0 positioned ^-1.05 ^ ^0.45 as @e[type=mule,tag=pd_frv_p1] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id run tp @s ~ ~ ~ ~ 0
execute if entity @s[tag=pd_p1_peek] rotated ~ 0 positioned ^-1.75 ^0.55 ^0.45 as @e[type=mule,tag=pd_frv_p1] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id run tp @s ~ ~ ~ ~ 0
execute if entity @s[tag=!pd_p2_peek] rotated ~ 0 positioned ^1.05 ^ ^-0.95 as @e[type=mule,tag=pd_frv_p2] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id run tp @s ~ ~ ~ ~ 0
execute if entity @s[tag=pd_p2_peek] rotated ~ 0 positioned ^1.75 ^0.55 ^-0.95 as @e[type=mule,tag=pd_frv_p2] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id run tp @s ~ ~ ~ ~ 0
execute if entity @s[tag=!pd_p3_peek] rotated ~ 0 positioned ^-1.05 ^ ^-0.95 as @e[type=mule,tag=pd_frv_p3] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id run tp @s ~ ~ ~ ~ 0
execute if entity @s[tag=pd_p3_peek] rotated ~ 0 positioned ^-1.75 ^0.55 ^-0.95 as @e[type=mule,tag=pd_frv_p3] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id run tp @s ~ ~ ~ ~ 0

# 炮手座：仅在上下座瞬间切换 scale，平时零属性刷包
execute if entity @s[tag=pd_has_gunner,tag=!pd_gunner_up] as @e[type=mule,tag=pd_frv_gunner] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id run attribute @s minecraft:scale base set 0.5
execute if entity @s[tag=pd_has_gunner,tag=!pd_gunner_up] run tag @s add pd_gunner_up
execute if entity @s[tag=!pd_has_gunner,tag=pd_gunner_up] as @e[type=mule,tag=pd_frv_gunner] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id run attribute @s minecraft:scale base set 1.4
execute if entity @s[tag=!pd_has_gunner,tag=pd_gunner_up] run tag @s remove pd_gunner_up
execute if entity @s[tag=pd_has_gunner] rotated ~ 0 positioned ^ ^2.98 ^-1.55 as @e[type=mule,tag=pd_frv_gunner] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id run tp @s ~ ~ ~ ~ 0
execute if entity @s[tag=!pd_has_gunner] rotated ~ 0 positioned ^ ^1.35 ^-2.35 as @e[type=mule,tag=pd_frv_gunner] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id run tp @s ~ ~ ~ ~ 0

execute rotated ~ 0 positioned ^ ^0.4 ^1.8 as @e[type=villager,tag=pd_frv_hb_f] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id run tp @s ~ ~ ~
execute rotated ~ 0 positioned ^ ^0.4 ^-1.4 as @e[type=villager,tag=pd_frv_hb_r] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id run tp @s ~ ~ ~
execute positioned ~ ~1.8 ~ as @e[type=armor_stand,tag=pd_mech_lock] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id run tp @s ~ ~ ~
execute as @e[type=armor_stand,tag=pd_mech_lock] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id run data modify entity @s OnGround set value 1b
execute positioned ~ ~6.0 ~ as @e[type=interaction,tag=pd_frv_gctrl] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id run tp @s ~ ~ ~

# 3) 转发前/后中继受击箱伤害至 320 HP 主血池
execute as @e[type=villager,tag=pd_frv_hb] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id run function djzc444_pd:stratagem/entries/frv_m102/relay_hb

# 4) 状态切换式修改 NoAI / Invulnerable / scale（仅在上下车瞬间改一次，驾驶中 0 次 data modify 与 attribute，彻底消除抽搐且主驾秒上车！）
execute if entity @s[tag=!pd_frv_dropping,tag=pd_has_driver,tag=!pd_frv_driven] run data modify entity @s NoAI set value 0b
execute if entity @s[tag=!pd_frv_dropping,tag=pd_has_driver,tag=!pd_frv_driven] run data modify entity @s Invulnerable set value 1b
execute if entity @s[tag=!pd_frv_dropping,tag=pd_has_driver,tag=!pd_frv_driven] run attribute @s minecraft:scale base set 0.82
execute if entity @s[tag=!pd_frv_dropping,tag=pd_has_driver,tag=!pd_frv_driven] run tag @s add pd_frv_driven

execute if entity @s[tag=!pd_frv_dropping,tag=!pd_has_driver,tag=pd_frv_driven] run data modify entity @s NoAI set value 1b
execute if entity @s[tag=!pd_frv_dropping,tag=!pd_has_driver,tag=pd_frv_driven] run data modify entity @s Invulnerable set value 0b
execute if entity @s[tag=!pd_frv_dropping,tag=!pd_has_driver,tag=pd_frv_driven] run attribute @s minecraft:scale base set 1.45
execute if entity @s[tag=!pd_frv_dropping,tag=!pd_has_driver,tag=pd_frv_driven] run attribute @s minecraft:movement_speed base set 0.475
execute if entity @s[tag=!pd_frv_dropping,tag=!pd_has_driver,tag=pd_frv_driven] run tag @s remove pd_frv_rev
execute if entity @s[tag=!pd_frv_dropping,tag=!pd_has_driver,tag=pd_frv_driven] run tag @s remove pd_frv_driven

# 驱动车尾机枪手位与主驾驶位；无炮手时炮塔用单条原子 tp 平滑回正车体朝向
execute as @e[type=mule,tag=pd_frv_gunner] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id on passengers if entity @s[type=player] at @s run function djzc444_pd:stratagem/entries/frv_m102/gunner_tick
execute on passengers if entity @s[type=player] at @s run function djzc444_pd:stratagem/entries/frv_m102/driver_tick
execute if entity @s[tag=!pd_has_gunner] rotated ~ 0 positioned ^ ^3.38 ^-0.70 as @e[type=block_display,tag=pd_frv_turret] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id run tp @s ~ ~ ~ ~ 0

# 5) 高速撞击伤害（20 点穿盾伤害）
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
