# 鹈鹕-1 后舱乘员每 tick 驱动（@s = 乘员玩家）：舱内 100% 减伤，空中跳离自动给予缓降 I
tag @s add pd_in_mech
tag @s add pd_in_pelican
effect give @s minecraft:resistance 2 4 true

execute if score #clock djzc444_pd.tick20 matches 0 run function djzc444_pd:stratagem/entries/pelican_transport/hud_prep
execute if score #clock djzc444_pd.tick20 matches 10 run function djzc444_pd:stratagem/entries/pelican_transport/hud_prep