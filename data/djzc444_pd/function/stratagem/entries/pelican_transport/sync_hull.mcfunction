# 宏函数：按堡垒同款慢速水平转向阻尼朝向 $(yaw)（最大 2.5°/tick = 50°/秒）同步鹈鹕二号 3D 模型、机鼻炮塔、4 名乘员位、受击箱、锁定信标与尾焰
$execute as @e[type=block_display,tag=pd_pelican_fly_part] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id run tp @s ~ ~ ~ $(yaw) 0
$execute rotated $(yaw) 0 positioned ^ ^0.15 ^1.85 as @e[type=block_display,tag=pd_pelican_turret] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id run tp @s ~ ~ ~ $(yaw) 0
$execute rotated $(yaw) 0 positioned ^1.25 ^0.35 ^-4.3 as @e[type=mule,tag=pd_pelican_p1] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id run tp @s ~ ~ ~ $(yaw) 0
$execute rotated $(yaw) 0 positioned ^-1.25 ^0.35 ^-4.3 as @e[type=mule,tag=pd_pelican_p2] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id run tp @s ~ ~ ~ $(yaw) 0
$execute rotated $(yaw) 0 positioned ^1.25 ^0.35 ^-6.3 as @e[type=mule,tag=pd_pelican_p3] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id run tp @s ~ ~ ~ $(yaw) 0
$execute rotated $(yaw) 0 positioned ^-1.25 ^0.35 ^-6.3 as @e[type=mule,tag=pd_pelican_p4] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id run tp @s ~ ~ ~ $(yaw) 0
$execute rotated $(yaw) 0 positioned ^ ^0.8 ^-0.8 as @e[type=villager,tag=pd_pelican_hb_f] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id run tp @s ~ ~ ~
$execute rotated $(yaw) 0 positioned ^ ^0.9 ^-4.8 as @e[type=villager,tag=pd_pelican_hb_r] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id run tp @s ~ ~ ~
$execute rotated $(yaw) 0 positioned ^ ^0.3 ^-3.5 as @e[type=armor_stand,tag=pd_pelican_lock] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id run tp @s ~ ~ ~
$execute if entity @s[tag=!pd_pelican_fly_dropping,tag=!pd_has_pilot] rotated $(yaw) 0 positioned ^ ^ ^0.8 as @e[type=interaction,tag=pd_pelican_board] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id run tp @s ~ ~ ~
$execute if score #clock djzc444_pd.tick20 matches 0 rotated $(yaw) 0 run particle minecraft:soul_fire_flame ^4.55 ^-0.45 ^-2.8 0.3 0.15 0.45 0.03 5 force
$execute if score #clock djzc444_pd.tick20 matches 0 rotated $(yaw) 0 run particle minecraft:soul_fire_flame ^-4.55 ^-0.45 ^-2.8 0.3 0.15 0.45 0.03 5 force
execute as @e[type=armor_stand,tag=pd_pelican_lock] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id run data modify entity @s OnGround set value 0b
execute positioned ~ ~8.0 ~ as @e[type=interaction,tag=pd_pelican_gctrl] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id run tp @s ~ ~ ~
