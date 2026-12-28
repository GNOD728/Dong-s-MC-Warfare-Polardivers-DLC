execute if entity @s[type=pillager] if entity @p[team=CT,gamemode=!spectator,distance=..14] run return run function djzc444_pd:pve/arrive
execute if entity @p[team=CT,gamemode=!spectator,distance=..8] run return run function djzc444_pd:pve/arrive
execute at @p[team=CT,gamemode=!spectator,distance=..32] run function djzc444_pd:pve/patrol_player
