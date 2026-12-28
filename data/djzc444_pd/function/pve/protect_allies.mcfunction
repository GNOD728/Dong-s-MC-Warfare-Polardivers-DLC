scoreboard players add @s djzc444_pd.pve_fire 1
execute if score @s djzc444_pd.pve_fire matches 45.. run return run kill @s
# 为弩手本人保留出膛空间，拦下即将撞到同伴的弹药。
execute unless entity @e[tag=pd_pve_mob,distance=..7] run return 0
execute on origin run tag @s add pd_pve_shooter
execute if entity @s[type=firework_rocket] if entity @e[tag=pd_pve_mob,tag=!pd_pve_shooter,distance=..7] run tag @s add pd_pve_abort
execute positioned ~ ~-1 ~ if entity @e[tag=pd_pve_mob,tag=!pd_pve_shooter,distance=..2.3] run tag @s add pd_pve_abort
execute on origin run tag @s remove pd_pve_shooter
execute if entity @s[tag=pd_pve_abort] run kill @s
