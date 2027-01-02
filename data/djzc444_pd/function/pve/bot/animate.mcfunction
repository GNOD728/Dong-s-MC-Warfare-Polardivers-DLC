data modify storage djzc444_pd:pve yaw set from entity @s Rotation[0]
execute on passengers if entity @s[tag=pd_bot_skin] run data modify entity @s Rotation[0] set from storage djzc444_pd:pve yaw
execute if entity @s[tag=pd_kick,tag=!pd_held] on passengers if entity @s[tag=pd_recoil] run function djzc444_pd:pve/bot/idle
execute unless entity @s[tag=pd_held] run tag @s remove pd_kick
tag @s remove pd_held
execute store result score #xNow djzc444_pd.pve_calc run data get entity @s Pos[0] 16
execute store result score #zNow djzc444_pd.pve_calc run data get entity @s Pos[2] 16
scoreboard players set #move djzc444_pd.pve_calc 0
execute unless score @s djzc444_pd.bot_x = #xNow djzc444_pd.pve_calc run scoreboard players set #move djzc444_pd.pve_calc 1
execute unless score @s djzc444_pd.bot_z = #zNow djzc444_pd.pve_calc run scoreboard players set #move djzc444_pd.pve_calc 1
scoreboard players operation @s djzc444_pd.bot_x = #xNow djzc444_pd.pve_calc
scoreboard players operation @s djzc444_pd.bot_z = #zNow djzc444_pd.pve_calc
execute if score #move djzc444_pd.pve_calc matches 0 if score @s djzc444_pd.bot_phase matches 1.. on passengers if entity @s[tag=pd_stride_0] run function djzc444_pd:pve/bot/idle
execute if score #move djzc444_pd.pve_calc matches 0 if score @s djzc444_pd.bot_phase matches 1.. on passengers if entity @s[tag=pd_stride_1] run function djzc444_pd:pve/bot/idle
execute if score #move djzc444_pd.pve_calc matches 0 run return run scoreboard players set @s djzc444_pd.bot_phase 0
scoreboard players add @s djzc444_pd.bot_phase 1
execute if score @s djzc444_pd.bot_phase matches 5.. run scoreboard players set @s djzc444_pd.bot_phase 1
execute if score @s djzc444_pd.bot_phase matches 1 on passengers if entity @s[tag=pd_stride_0] run function djzc444_pd:pve/bot/ahead
execute if score @s djzc444_pd.bot_phase matches 1 on passengers if entity @s[tag=pd_stride_1] run function djzc444_pd:pve/bot/back
execute if score @s djzc444_pd.bot_phase matches 3 on passengers if entity @s[tag=pd_stride_0] run function djzc444_pd:pve/bot/back
execute if score @s djzc444_pd.bot_phase matches 3 on passengers if entity @s[tag=pd_stride_1] run function djzc444_pd:pve/bot/ahead
