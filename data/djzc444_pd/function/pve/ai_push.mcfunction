data modify storage djzc444_pd:pve dest set from entity @e[type=marker,tag=pd_pve_center,sort=nearest,limit=1] Pos
execute if score @s djzc444_pd.pve_stuck matches 1.. if score @s djzc444_pd.pve_lx matches 1 run data modify storage djzc444_pd:pve dest set from entity @e[type=marker,tag=pd_pve_north,distance=..17,sort=nearest,limit=1] Pos
execute if score @s djzc444_pd.pve_stuck matches 1.. if score @s djzc444_pd.pve_lx matches 2 run data modify storage djzc444_pd:pve dest set from entity @e[type=marker,tag=pd_pve_south,distance=..17,sort=nearest,limit=1] Pos
function djzc444_pd:pve/patrol_pos
