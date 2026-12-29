# TD-220 堡垒坦克歼击车每 tick 驱动（运行于主体坐骑 horse 上，3人车组：1主驾 + 2副驾）
tag @s add pd_bastion_cur
scoreboard players operation #cur_mid djzc444_pd.mech_id = @s djzc444_pd.mech_id
scoreboard players remove @s[scores={djzc444_pd.m_cdl=1..}] djzc444_pd.m_cdl 1
scoreboard players remove @s[scores={djzc444_pd.m_cdr=1..}] djzc444_pd.m_cdr 1
scoreboard players remove @s[scores={djzc444_pd.m_legs=1..}] djzc444_pd.m_legs 1
scoreboard players remove @s[scores={djzc444_pd.m_stomp=1..}] djzc444_pd.m_stomp 1

# 兜底确保主体马、双副驾坐骑与前后中继受击箱始终完全隐身，且马鞍绝对无法取下
effect give @s minecraft:invisibility 5 0 true
execute as @e[type=villager,tag=pd_bastion_hb] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id run effect give @s minecraft:invisibility 5 0 true
execute as @e[type=mule,tag=pd_bastion_sub] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id run effect give @s minecraft:invisibility 5 0 true
execute unless items entity @s saddle minecraft:saddle run item replace entity @s saddle with minecraft:saddle[minecraft:equippable={slot:"saddle"},minecraft:enchantments={"minecraft:binding_curse":1},minecraft:custom_data={tags:["pd_bastion_saddle"]}]
execute as @e[type=mule,tag=pd_bastion_sub] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id unless items entity @s saddle minecraft:saddle run item replace entity @s saddle with minecraft:saddle[minecraft:equippable={slot:"saddle"},minecraft:enchantments={"minecraft:binding_curse":1},minecraft:custom_data={tags:["pd_bastion_saddle"]}]
clear @a minecraft:saddle[minecraft:custom_data={tags:["pd_bastion_saddle"]}]

# 0) 离地 6 格垂直空投阶段
execute if entity @s[tag=pd_bastion_dropping] run function djzc444_pd:stratagem/entries/tank_bastion/drop_step

# 1) 检测主驾与左右双副驾乘员状态（先判定副驾是否按住空格探头，再同步模型与舱位高度实现零延迟探头）
tag @s remove pd_has_driver
tag @s remove pd_sub_l_peek
tag @s remove pd_sub_r_peek
scoreboard players set #b_crew djzc444_pd.calc 0
execute on passengers if entity @s[type=player] run tag @e[type=horse,tag=pd_bastion_cur,limit=1] add pd_has_driver
execute if entity @s[tag=pd_has_driver] run scoreboard players add #b_crew djzc444_pd.calc 1

execute as @e[type=mule,tag=pd_bastion_sub_l] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id on passengers if entity @s[type=player] run scoreboard players add #b_crew djzc444_pd.calc 1
execute as @e[type=mule,tag=pd_bastion_sub_r] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id on passengers if entity @s[type=player] run scoreboard players add #b_crew djzc444_pd.calc 1
execute as @e[type=mule,tag=pd_bastion_sub_l] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id on passengers if entity @s[type=player] at @s run function djzc444_pd:stratagem/entries/tank_bastion/sub_l_tick
execute as @e[type=mule,tag=pd_bastion_sub_r] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id on passengers if entity @s[type=player] at @s run function djzc444_pd:stratagem/entries/tank_bastion/sub_r_tick

# 2) 重型履带慢速水平转向阻尼（上限 2.5°/tick = 50°/秒）
execute if entity @s[tag=pd_has_driver,tag=!pd_bastion_dropping] store result score #tgt_yaw djzc444_pd.calc run data get entity @s Rotation[0] 10
execute if entity @s[tag=pd_has_driver,tag=!pd_bastion_dropping] run scoreboard players operation #dyaw djzc444_pd.calc = #tgt_yaw djzc444_pd.calc
execute if entity @s[tag=pd_has_driver,tag=!pd_bastion_dropping] run scoreboard players operation #dyaw djzc444_pd.calc -= @s djzc444_pd.orient
execute if entity @s[tag=pd_has_driver,tag=!pd_bastion_dropping] if score #dyaw djzc444_pd.calc matches 1801.. run scoreboard players remove #dyaw djzc444_pd.calc 3600
execute if entity @s[tag=pd_has_driver,tag=!pd_bastion_dropping] if score #dyaw djzc444_pd.calc matches ..-1801 run scoreboard players add #dyaw djzc444_pd.calc 3600
execute if entity @s[tag=pd_has_driver,tag=!pd_bastion_dropping] if score #dyaw djzc444_pd.calc matches 1801.. run scoreboard players remove #dyaw djzc444_pd.calc 3600
execute if entity @s[tag=pd_has_driver,tag=!pd_bastion_dropping] if score #dyaw djzc444_pd.calc matches ..-1801 run scoreboard players add #dyaw djzc444_pd.calc 3600
execute if entity @s[tag=pd_has_driver,tag=!pd_bastion_dropping] if score #dyaw djzc444_pd.calc matches 26.. run scoreboard players set #dyaw djzc444_pd.calc 25
execute if entity @s[tag=pd_has_driver,tag=!pd_bastion_dropping] if score #dyaw djzc444_pd.calc matches ..-26 run scoreboard players set #dyaw djzc444_pd.calc -25
execute if entity @s[tag=pd_has_driver,tag=!pd_bastion_dropping] run scoreboard players operation @s djzc444_pd.orient += #dyaw djzc444_pd.calc
execute if score @s djzc444_pd.orient matches 1801.. run scoreboard players remove @s djzc444_pd.orient 3600
execute if score @s djzc444_pd.orient matches ..-1801 run scoreboard players add @s djzc444_pd.orient 3600

# 转向时播放低沉履带金属转动声
execute if entity @s[tag=pd_has_driver,tag=!pd_bastion_dropping] if score #clock djzc444_pd.tick20 matches 0 if score #dyaw djzc444_pd.calc matches 12.. run playsound minecraft:block.netherite_block.step master @a[distance=..24] ~ ~ ~ 0.65 0.55
execute if entity @s[tag=pd_has_driver,tag=!pd_bastion_dropping] if score #clock djzc444_pd.tick20 matches 0 if score #dyaw djzc444_pd.calc matches ..-12 run playsound minecraft:block.netherite_block.step master @a[distance=..24] ~ ~ ~ 0.65 0.55
execute if entity @s[tag=pd_has_driver,tag=!pd_bastion_dropping] if score #clock djzc444_pd.tick20 matches 10 if score #dyaw djzc444_pd.calc matches 12.. run playsound minecraft:block.netherite_block.step master @a[distance=..24] ~ ~ ~ 0.65 0.55
execute if entity @s[tag=pd_has_driver,tag=!pd_bastion_dropping] if score #clock djzc444_pd.tick20 matches 10 if score #dyaw djzc444_pd.calc matches ..-12 run playsound minecraft:block.netherite_block.step master @a[distance=..24] ~ ~ ~ 0.65 0.55

# 3) 按慢速车体朝向同步 3D 模型、双副驾坐骑（含探头高度）、前后中继受击箱与导弹锁定信标
data modify storage djzc444_pd:stratagem b_rot set value {yaw:0.0f}
execute store result storage djzc444_pd:stratagem b_rot.yaw float 0.1 run scoreboard players get @s djzc444_pd.orient
function djzc444_pd:stratagem/entries/tank_bastion/sync_hull with storage djzc444_pd:stratagem b_rot

# 4) 转发前后中继受击箱的任意伤害至主车体 800 HP 血池
execute as @e[type=villager,tag=pd_bastion_hb] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id run function djzc444_pd:stratagem/entries/tank_bastion/relay_hb

# 有人驾驶时解锁 NoAI 并开启主坐骑 Invulnerable（由前/中/后村民中继箱无损承伤，彻底消除马匹受惊停滞）；无人驾驶时锁定 NoAI 且允许直接受击与无遮挡登车
execute if entity @s[tag=!pd_bastion_dropping,tag=pd_has_driver] run data modify entity @s NoAI set value 0b
execute if entity @s[tag=!pd_bastion_dropping,tag=!pd_has_driver] run data modify entity @s NoAI set value 1b
execute if entity @s[tag=pd_has_driver] run data modify entity @s Invulnerable set value 1b
execute if entity @s[tag=!pd_has_driver] run data modify entity @s Invulnerable set value 0b
execute if entity @s[tag=!pd_has_driver] run scoreboard players set @s djzc444_pd.team 0
execute if entity @s[tag=!pd_has_driver] as @e[type=armor_stand,tag=pd_mech_lock] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id run team leave @s
execute if entity @s[tag=!pd_has_driver] run attribute @s minecraft:movement_speed base set 0.088

# 驱动主驾驶位
execute on passengers if entity @s[type=player] at @s run function djzc444_pd:stratagem/entries/tank_bastion/driver_tick
execute if entity @s[tag=!pd_has_driver] as @e[type=interaction,tag=pd_bastion_ctrl] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id if data entity @s attack run data remove entity @s attack
execute if entity @s[tag=!pd_has_driver] as @e[type=interaction,tag=pd_bastion_ctrl] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id if data entity @s interaction run data remove entity @s interaction
execute if entity @s[tag=!pd_has_driver] positioned ~ ~6.0 ~ as @e[type=interaction,tag=pd_bastion_ctrl] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id run tp @s ~ ~ ~

# 5) 重型履带碾压：仅有人驾驶且真实移动时，对车下 5.0 格内非乘员实体造成 45 点穿盾伤害（敌我不分）
execute if entity @s[tag=pd_has_driver,tag=!pd_bastion_dropping] if predicate djzc444_pd:mech_moving if score @s djzc444_pd.m_stomp matches 0 run function djzc444_pd:stratagem/entries/tank_bastion/stomp

# 低血量（<250 HP）车体冒黑烟火星警告
execute store result score #bhp djzc444_pd.calc run data get entity @s Health 1
execute if score #bhp djzc444_pd.calc matches ..250 if score #clock djzc444_pd.tick20 matches 0 run particle minecraft:campfire_cosy_smoke ~ ~3.2 ~ 1.2 0.3 1.2 0.03 6 force
execute if score #bhp djzc444_pd.calc matches ..250 if score #clock djzc444_pd.tick20 matches 10 run particle minecraft:lava ~ ~2.8 ~ 0.9 0.2 0.9 0.02 4 force

tag @a remove pd_bastion_crew_cur
tag @s remove pd_has_driver
tag @s remove pd_sub_l_peek
tag @s remove pd_sub_r_peek
tag @s remove pd_bastion_cur
