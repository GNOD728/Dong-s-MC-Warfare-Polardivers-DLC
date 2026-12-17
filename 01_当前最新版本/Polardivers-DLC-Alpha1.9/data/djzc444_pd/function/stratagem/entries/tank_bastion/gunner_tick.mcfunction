# 堡垒炮手每 tick 驱动（@s = 炮手位玩家）
# 炮手左键接管 120mm 反坦克主炮，且享有车头前向 ±25° 射界微调！
tag @s add pd_bastion_crew_cur
tag @s add pd_in_mech
effect give @s minecraft:resistance 1 4 true

# 将炮手开火捕获体同步至炮手视眼前方 1.5 格
execute anchored eyes positioned ^ ^ ^1.5 as @e[type=interaction,tag=pd_bastion_gctrl] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id run tp @s ~ ~-0.55 ~

tag @e[type=horse,tag=pd_bastion_cur,limit=1] remove pd_gtrig_l
execute as @e[type=interaction,tag=pd_bastion_gctrl] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id if data entity @s attack run tag @e[type=horse,tag=pd_bastion_cur,limit=1] add pd_gtrig_l
execute as @e[type=interaction,tag=pd_bastion_gctrl] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id if data entity @s attack run data remove entity @s attack
execute as @e[type=interaction,tag=pd_bastion_gctrl] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id if data entity @s interaction run data remove entity @s interaction

execute if entity @e[type=horse,tag=pd_bastion_cur,tag=pd_gtrig_l] run function djzc444_pd:stratagem/entries/tank_bastion/fire_main_gunner

# 每 5 tick 刷新炮手 HUD
execute if score #clock djzc444_pd.tick20 matches 0 run function djzc444_pd:stratagem/entries/tank_bastion/hud_prep
execute if score #clock djzc444_pd.tick20 matches 5 run function djzc444_pd:stratagem/entries/tank_bastion/hud_prep
execute if score #clock djzc444_pd.tick20 matches 10 run function djzc444_pd:stratagem/entries/tank_bastion/hud_prep
execute if score #clock djzc444_pd.tick20 matches 15 run function djzc444_pd:stratagem/entries/tank_bastion/hud_prep
