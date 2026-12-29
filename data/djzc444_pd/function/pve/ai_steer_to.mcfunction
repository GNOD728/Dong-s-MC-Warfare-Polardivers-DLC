execute if entity @s[tag=pd_pve_hunter,tag=!pd_pve_transfer] if entity @p[team=CT,gamemode=!spectator,distance=..32] run return run function djzc444_pd:pve/ai_hunter
execute unless entity @e[type=marker,tag=pd_pve_center] run return 0
execute if entity @e[type=marker,tag=pd_pve_center,distance=..3] run return run function djzc444_pd:pve/arrive
execute unless entity @e[type=marker,tag=pd_pve_center,distance=..16] unless entity @a[team=CT,gamemode=!spectator,distance=..14] run function djzc444_pd:pve/watch_progress
execute if score @s djzc444_pd.pve_idle matches 5..8 unless entity @e[type=marker,tag=pd_pve_center,distance=..16] unless entity @a[team=CT,gamemode=!spectator,distance=..14] run return run data merge entity @s {Patrolling:1b}
# A 点西侧障碍会挡住直奔 C3 的队伍，先从南侧缺口通过
execute unless score A djzc.gameflow matches 0 if entity @s[x=-317,y=52,z=-866,dx=36,dy=26,dz=24] run return run function djzc444_pd:pve/patrol {x:-298,y:63,z:-831}
# A -> B: cross east along the open strip north of the barricades, then turn south.
execute unless score A djzc.gameflow matches 0 if score B djzc.gameflow matches 0 if entity @s[x=-307,y=52,z=-826,dx=32,dy=26,dz=23] run return run function djzc444_pd:pve/patrol {x:-269,y:63,z:-808}
execute unless score A djzc.gameflow matches 0 if score B djzc.gameflow matches 0 if entity @s[x=-275,y=52,z=-818,dx=11,dy=26,dz=21] run return run function djzc444_pd:pve/patrol {x:-267,y:63,z:-790}
execute unless score @s djzc444_pd.pve_lz = @e[type=marker,tag=pd_pve_center,sort=nearest,limit=1] djzc444_pd.pve_lz run scoreboard players set @s djzc444_pd.pve_stuck 18
scoreboard players operation @s djzc444_pd.pve_lz = @e[type=marker,tag=pd_pve_center,sort=nearest,limit=1] djzc444_pd.pve_lz
execute if entity @s[tag=pd_pve_transfer] run scoreboard players set @s djzc444_pd.pve_stuck 0
execute if entity @s[tag=pd_pve_transfer] run tag @s remove pd_pve_transfer
execute if entity @e[type=marker,tag=pd_pve_center,distance=..12] run scoreboard players set @s djzc444_pd.pve_stuck 0
execute if score @s djzc444_pd.pve_stuck matches 1.. run scoreboard players remove @s djzc444_pd.pve_stuck 1
execute if score @s djzc444_pd.pve_lx matches 1 if entity @e[type=marker,tag=pd_pve_north,distance=..6] run scoreboard players set @s djzc444_pd.pve_stuck 0
execute if score @s djzc444_pd.pve_lx matches 2 if entity @e[type=marker,tag=pd_pve_south,distance=..6] run scoreboard players set @s djzc444_pd.pve_stuck 0
execute at @e[type=marker,tag=pd_pve_center,sort=nearest,limit=1] run function djzc444_pd:pve/ai_push
