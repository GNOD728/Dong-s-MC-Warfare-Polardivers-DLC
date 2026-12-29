# EXO-49 解放者外骨骼每 tick 驱动（运行于主体坐骑 horse 上）
tag @s add pd_mech_cur
scoreboard players operation #cur_mid djzc444_pd.mech_id = @s djzc444_pd.mech_id
scoreboard players remove @s[scores={djzc444_pd.m_cdl=1..}] djzc444_pd.m_cdl 1
scoreboard players remove @s[scores={djzc444_pd.m_cdr=1..}] djzc444_pd.m_cdr 1
scoreboard players remove @s[scores={djzc444_pd.m_stomp=1..}] djzc444_pd.m_stomp 1

# 兜底确保主体马与 4 个部位村民始终完全隐身，且马鞍绝对无法被取下
effect give @s minecraft:invisibility 5 0 true
execute as @e[type=villager,tag=pd_mech_hb] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id run effect give @s minecraft:invisibility 5 0 true
execute unless items entity @s saddle minecraft:saddle run item replace entity @s saddle with minecraft:saddle[minecraft:equippable={slot:"saddle"},minecraft:enchantments={"minecraft:binding_curse":1},minecraft:custom_data={tags:["pd_mech_saddle"]}]
clear @a minecraft:saddle[minecraft:custom_data={tags:["pd_mech_saddle"]}]

# 0) 原地 5 格垂直投放阶段（全程 NoAI:1b 垂直受控下降，绝不后退/冰面打滑）
execute if entity @s[tag=pd_mech_dropping] run function djzc444_pd:stratagem/entries/mech_emancipator/drop_step

# 1) 同步 4×3×3 3D block_display 模型部件与冬战导弹锁定信标到机甲坐标
execute rotated ~ 0 as @e[type=block_display,tag=pd_mech_part] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id run tp @s ~ ~ ~ ~ 0
execute positioned ~ ~0.2 ~ as @e[type=armor_stand,tag=pd_mech_lock] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id run tp @s ~ ~ ~
execute as @e[type=armor_stand,tag=pd_mech_lock] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id run data modify entity @s OnGround set value 1b

# 2) 同步 4 个独立受击部位（左臂/右臂/左腿/右腿）到大型机甲对应局部坐标
execute rotated ~ 0 positioned ^2.1 ^2.4 ^0.8 as @e[type=villager,tag=pd_mech_hb_al] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id run tp @s ~ ~ ~
execute rotated ~ 0 positioned ^-2.1 ^2.4 ^0.8 as @e[type=villager,tag=pd_mech_hb_ar] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id run tp @s ~ ~ ~
execute rotated ~ 0 positioned ^1.15 ^ ^-0.15 as @e[type=villager,tag=pd_mech_hb_ll] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id run tp @s ~ ~ ~
execute rotated ~ 0 positioned ^-1.15 ^ ^-0.15 as @e[type=villager,tag=pd_mech_hb_lr] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id run tp @s ~ ~ ~

# 3) 检测四肢是否被摧毁（仅检测对应受击体是否存活）
tag @s remove pd_hb_alive
execute as @e[type=villager,tag=pd_mech_hb_al] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id run tag @e[type=horse,tag=pd_mech_cur,limit=1] add pd_hb_alive
execute if entity @s[tag=pd_ok_al,tag=!pd_hb_alive] run function djzc444_pd:stratagem/entries/mech_emancipator/limb_break_al

tag @s remove pd_hb_alive
execute as @e[type=villager,tag=pd_mech_hb_ar] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id run tag @e[type=horse,tag=pd_mech_cur,limit=1] add pd_hb_alive
execute if entity @s[tag=pd_ok_ar,tag=!pd_hb_alive] run function djzc444_pd:stratagem/entries/mech_emancipator/limb_break_ar

tag @s remove pd_hb_alive
execute as @e[type=villager,tag=pd_mech_hb_ll] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id run tag @e[type=horse,tag=pd_mech_cur,limit=1] add pd_hb_alive
execute if entity @s[tag=pd_ok_ll,tag=!pd_hb_alive] run function djzc444_pd:stratagem/entries/mech_emancipator/limb_break_ll

tag @s remove pd_hb_alive
execute as @e[type=villager,tag=pd_mech_hb_lr] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id run tag @e[type=horse,tag=pd_mech_cur,limit=1] add pd_hb_alive
execute if entity @s[tag=pd_ok_lr,tag=!pd_hb_alive] run function djzc444_pd:stratagem/entries/mech_emancipator/limb_break_lr
tag @s remove pd_hb_alive

# 损毁部位持续冒黑烟火星（每 5 tick）
execute if score #clock djzc444_pd.tick20 matches 0 if entity @s[tag=!pd_ok_al] rotated ~ 0 run particle minecraft:campfire_cosy_smoke ^1.4 ^1.9 ^0.3 0.18 0.18 0.18 0.02 3 force
execute if score #clock djzc444_pd.tick20 matches 5 if entity @s[tag=!pd_ok_ar] rotated ~ 0 run particle minecraft:campfire_cosy_smoke ^-1.4 ^1.9 ^0.3 0.18 0.18 0.18 0.02 3 force
execute if score #clock djzc444_pd.tick20 matches 10 if entity @s[tag=!pd_ok_ll] rotated ~ 0 run particle minecraft:lava ^0.8 ^0.5 ^ 0.12 0.12 0.12 0.02 3 force
execute if score #clock djzc444_pd.tick20 matches 15 if entity @s[tag=!pd_ok_lr] rotated ~ 0 run particle minecraft:lava ^-0.8 ^0.5 ^ 0.12 0.12 0.12 0.02 3 force

# 4) 驾驶员联动：有人驾驶时解锁 NoAI 并由躯干中继箱无损承伤（彻底消除马匹受惊停滞）；无人驾驶时锁定 NoAI 且无遮挡登机
tag @s remove pd_has_pilot
execute on passengers if entity @s[type=player] run tag @e[type=horse,tag=pd_mech_cur,limit=1] add pd_has_pilot
execute if entity @s[tag=!pd_mech_dropping,tag=pd_has_pilot] run data modify entity @s NoAI set value 0b
execute if entity @s[tag=!pd_mech_dropping,tag=!pd_has_pilot] run data modify entity @s NoAI set value 1b
execute if entity @s[tag=pd_has_pilot] run data modify entity @s Invulnerable set value 1b
execute if entity @s[tag=!pd_has_pilot] run data modify entity @s Invulnerable set value 0b
execute if entity @s[tag=!pd_has_pilot] run scoreboard players set @s djzc444_pd.team 0
execute if entity @s[tag=!pd_has_pilot] as @e[type=armor_stand,tag=pd_mech_lock] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id run team leave @s
execute if entity @s[tag=pd_has_pilot] positioned ~ ~0.4 ~ as @e[type=villager,tag=pd_mech_hb_body] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id run tp @s ~ ~ ~
execute if entity @s[tag=pd_has_pilot] as @e[type=villager,tag=pd_mech_hb_body] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id run attribute @s minecraft:scale base set 1.9
execute if entity @s[tag=!pd_has_pilot] positioned ~ ~0.2 ~ as @e[type=villager,tag=pd_mech_hb_body] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id run tp @s ~ ~ ~
execute if entity @s[tag=!pd_has_pilot] as @e[type=villager,tag=pd_mech_hb_body] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id run attribute @s minecraft:scale base set 0.06
execute as @e[type=villager,tag=pd_mech_hb_body] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id run function djzc444_pd:stratagem/entries/mech_emancipator/relay_body
execute on passengers if entity @s[type=player] at @s run function djzc444_pd:stratagem/entries/mech_emancipator/pilot_tick
execute if entity @s[tag=!pd_has_pilot] if score @s djzc444_pd.m_legs matches 2.. run attribute @s minecraft:movement_speed base set 0.102
execute if entity @s[tag=!pd_has_pilot] if score @s djzc444_pd.m_legs matches 1 run attribute @s minecraft:movement_speed base set 0.0663
execute if entity @s[tag=!pd_has_pilot] if score @s djzc444_pd.m_legs matches ..0 run attribute @s minecraft:movement_speed base set 0.0
execute if entity @s[tag=!pd_has_pilot] as @e[type=interaction,tag=pd_mech_ctrl] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id if data entity @s attack run data remove entity @s attack
execute if entity @s[tag=!pd_has_pilot] as @e[type=interaction,tag=pd_mech_ctrl] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id if data entity @s interaction run data remove entity @s interaction
execute if entity @s[tag=!pd_has_pilot] positioned ~ ~6.0 ~ as @e[type=interaction,tag=pd_mech_ctrl] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id run tp @s ~ ~ ~

# 5) 行走践踏伤害：仅有人驾驶且真实移动时，对脚下 3.2 格内非驾驶员实体造成 25 点穿盾伤害（敌我不分）
execute if entity @s[tag=pd_has_pilot,tag=!pd_mech_dropping] if predicate djzc444_pd:mech_moving if score @s djzc444_pd.m_stomp matches 0 run function djzc444_pd:stratagem/entries/mech_emancipator/stomp

tag @a remove pd_pilot_cur
tag @s remove pd_has_pilot
tag @s remove pd_mech_cur
