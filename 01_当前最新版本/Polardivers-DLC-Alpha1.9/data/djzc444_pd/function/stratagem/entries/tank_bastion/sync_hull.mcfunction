# 宏函数：按慢速阻尼后的真实车体朝向 $(yaw)（最大 2.5°/tick = 50°/秒）同步 12.5×6.0×4.5 模型、后置炮手座与前后中继受击箱
$execute as @e[type=block_display,tag=pd_bastion_part] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id run tp @s ~ ~ ~ $(yaw) 0
$execute rotated $(yaw) 0 positioned ^ ^ ^-2.4 as @e[type=horse,tag=pd_bastion_gseat] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id run tp @s ~ ~ ~ $(yaw) 0
$execute rotated $(yaw) 0 positioned ^ ^0.4 ^3.2 as @e[type=villager,tag=pd_bastion_hb_f] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id run tp @s ~ ~ ~
$execute rotated $(yaw) 0 positioned ^ ^0.4 ^-3.4 as @e[type=villager,tag=pd_bastion_hb_r] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id run tp @s ~ ~ ~
execute positioned ~ ~2.2 ~ as @e[type=armor_stand,tag=pd_mech_lock] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id run tp @s ~ ~ ~
execute as @e[type=armor_stand,tag=pd_mech_lock] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id run data modify entity @s OnGround set value 1b
