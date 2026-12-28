# 近距离保留原版弩射击，远距离使用实体弹道
scoreboard players remove @s djzc444_pd.pve_fire 1
execute if score @s djzc444_pd.pve_fire matches 1.. run return 0
execute if entity @a[team=CT,gamemode=!spectator,gamemode=!creative,distance=..12] run return 0
execute if entity @a[team=CT,gamemode=!spectator,gamemode=!creative,distance=12..42] anchored eyes facing entity @p[team=CT,gamemode=!spectator,gamemode=!creative,distance=12..42] eyes anchored feet run function djzc444_pd:pve/check_shot
