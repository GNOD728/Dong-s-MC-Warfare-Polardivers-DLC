scoreboard players set @s djzc444_pd.pve_stuck 0
execute store result score #side djzc444_pd.pve_calc run random value 0..1
execute facing entity @e[type=marker,tag=pd_pve_center,sort=nearest,limit=1] feet rotated ~ 0 if score #side djzc444_pd.pve_calc matches 0 run summon marker ^6 ^ ^4 {Tags:["pd_pve_waypoint"]}
execute facing entity @e[type=marker,tag=pd_pve_center,sort=nearest,limit=1] feet rotated ~ 0 if score #side djzc444_pd.pve_calc matches 1 run summon marker ^-6 ^ ^4 {Tags:["pd_pve_waypoint"]}
execute unless entity @e[type=marker,tag=pd_pve_waypoint,distance=..8] run return run scoreboard players set @s djzc444_pd.pve_idle 0
data modify storage djzc444_pd:pve dest set from entity @e[type=marker,tag=pd_pve_waypoint,distance=..8,limit=1] Pos
kill @e[type=marker,tag=pd_pve_waypoint,distance=..8]
function djzc444_pd:pve/patrol_pos
