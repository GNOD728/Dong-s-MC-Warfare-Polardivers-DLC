scoreboard players reset @s djzc444_pd.dlc
scoreboard players enable @s djzc444_pd.dlc
data modify storage djzc444_pd:ui dummy set value {my_team:"无阵营",my_c:"gray",enemy_team:"无阵营（任意武器可击）",enemy_c:"yellow"}
execute if entity @s[team=CT] run data modify storage djzc444_pd:ui dummy merge value {my_team:"CT（蓝方）",my_c:"aqua",enemy_team:"T（红方 · 自动敌对）",enemy_c:"red"}
execute if entity @s[team=T] run data modify storage djzc444_pd:ui dummy merge value {my_team:"T（红方）",my_c:"red",enemy_team:"CT（蓝方 · 自动敌对）",enemy_c:"aqua"}
function djzc444_pd:dummy/menu_dialog with storage djzc444_pd:ui dummy
