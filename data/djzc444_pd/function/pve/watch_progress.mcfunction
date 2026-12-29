# 每秒采样。原地踏步或在原地来回晃动时，改走近距离侧向目标。
execute store result score #px djzc444_pd.pve_calc run data get entity @s Pos[0] 1
execute store result score #pz djzc444_pd.pve_calc run data get entity @s Pos[2] 1
scoreboard players operation #dx djzc444_pd.pve_calc = #px djzc444_pd.pve_calc
scoreboard players operation #dz djzc444_pd.pve_calc = #pz djzc444_pd.pve_calc
scoreboard players operation #dx djzc444_pd.pve_calc -= @s djzc444_pd.pve_x
scoreboard players operation #dz djzc444_pd.pve_calc -= @s djzc444_pd.pve_z
scoreboard players add @s djzc444_pd.pve_idle 1
execute if score @s djzc444_pd.pve_idle matches 9.. run scoreboard players set @s djzc444_pd.pve_idle 0
execute unless score #dx djzc444_pd.pve_calc matches -2..2 run scoreboard players set @s djzc444_pd.pve_idle 0
execute unless score #dz djzc444_pd.pve_calc matches -2..2 run scoreboard players set @s djzc444_pd.pve_idle 0
execute if score @s djzc444_pd.pve_idle matches 0 run scoreboard players operation @s djzc444_pd.pve_x = #px djzc444_pd.pve_calc
execute if score @s djzc444_pd.pve_idle matches 0 run scoreboard players operation @s djzc444_pd.pve_z = #pz djzc444_pd.pve_calc
execute if score @s djzc444_pd.pve_idle matches 5 run function djzc444_pd:pve/pick_detour
