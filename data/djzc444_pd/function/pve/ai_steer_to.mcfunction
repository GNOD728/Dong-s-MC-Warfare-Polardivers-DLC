execute if entity @s[tag=pd_pve_hunter,tag=!pd_pve_transfer] if entity @p[team=CT,gamemode=!spectator,distance=..32] run return run function djzc444_pd:pve/ai_hunter
execute unless entity @e[type=marker,tag=pd_pve_center] run return 0
execute if entity @e[type=marker,tag=pd_pve_center,distance=..3] run return run function djzc444_pd:pve/arrive
execute unless score @s djzc444_pd.pve_lz = @e[type=marker,tag=pd_pve_center,sort=nearest,limit=1] djzc444_pd.pve_lz run scoreboard players set @s djzc444_pd.pve_stuck 18
scoreboard players operation @s djzc444_pd.pve_lz = @e[type=marker,tag=pd_pve_center,sort=nearest,limit=1] djzc444_pd.pve_lz
execute if entity @s[tag=pd_pve_transfer] run scoreboard players set @s djzc444_pd.pve_stuck 0
execute if entity @s[tag=pd_pve_transfer] run tag @s remove pd_pve_transfer
execute if entity @e[type=marker,tag=pd_pve_center,distance=..12] run scoreboard players set @s djzc444_pd.pve_stuck 0
execute if score @s djzc444_pd.pve_stuck matches 1.. run scoreboard players remove @s djzc444_pd.pve_stuck 1
execute if score @s djzc444_pd.pve_lx matches 1 if entity @e[type=marker,tag=pd_pve_north,distance=..6] run scoreboard players set @s djzc444_pd.pve_stuck 0
execute if score @s djzc444_pd.pve_lx matches 2 if entity @e[type=marker,tag=pd_pve_south,distance=..6] run scoreboard players set @s djzc444_pd.pve_stuck 0
execute at @e[type=marker,tag=pd_pve_center,sort=nearest,limit=1] run function djzc444_pd:pve/ai_push
