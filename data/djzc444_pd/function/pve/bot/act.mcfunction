execute if entity @s[tag=pd_bot_melee] run return 0
execute if entity @s[tag=pd_bot_dropship] run return 0
attribute @s minecraft:movement_speed modifier remove djzc444_pd:firing
scoreboard players remove @s djzc444_pd.pve_fire 1
execute if score @s djzc444_pd.pve_fire matches 1.. run return 0
execute unless entity @a[team=CT,gamemode=!spectator,gamemode=!creative,distance=3..40] run return 0
execute if entity @s[tag=pd_bot_flame] unless entity @a[team=CT,gamemode=!spectator,gamemode=!creative,distance=3..10] run return 0
execute if entity @s[tag=pd_bot_giant] positioned ~ ~10 ~ facing entity @p[team=CT,gamemode=!spectator,gamemode=!creative,distance=3..43] eyes positioned ~ ~-1.5 ~ run function djzc444_pd:pve/check_shot
execute unless entity @s[tag=pd_bot_giant] positioned ~ ~1.5 ~ facing entity @p[team=CT,gamemode=!spectator,gamemode=!creative,distance=3..40] eyes positioned ~ ~-1.5 ~ run function djzc444_pd:pve/check_shot
execute if entity @s[tag=pd_bot_rapid] if score @s djzc444_pd.pve_fire matches 1.. run scoreboard players set @s djzc444_pd.pve_fire 1
execute if entity @s[tag=pd_bot_flame] if score @s djzc444_pd.pve_fire matches 1.. run scoreboard players set @s djzc444_pd.pve_fire 1
