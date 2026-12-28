# 被宿主全局高度检查拦截的队友传送，只选择不同位置的非旁观队友
execute unless entity @a[team=CT,gamemode=!spectator,distance=1..] run return run function djzc444_pd:pve/no_teammate
execute if score @s djzc.tp matches 1 run tp @s @p[team=CT,gamemode=!spectator,distance=1..]
execute if score @s djzc.tp matches 2 run tp @s @r[team=CT,gamemode=!spectator,distance=1..]
scoreboard players reset @s djzc.tp
function djzc444:game/ctmsg/ctmsg_cover
