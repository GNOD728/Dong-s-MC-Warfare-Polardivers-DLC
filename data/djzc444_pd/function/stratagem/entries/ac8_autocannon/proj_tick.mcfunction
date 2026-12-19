# AC-8 机炮弹丸每 tick 推进 4 格（分 4 子步，每步 1 格防穿墙与穿高速航空兵）。
# ac_mode=0 穿甲高爆 (APHET) ｜ ac_mode=1 高射空爆 (FLAK) ｜ ac_mode=2 鹈鹕二号纯高爆 (HE)
execute if score @s djzc444_pd.ac_mode matches 0 run function djzc444_pd:stratagem/entries/ac8_autocannon/proj_step_aphet
execute unless entity @s run return 0
execute if score @s djzc444_pd.ac_mode matches 0 at @s run function djzc444_pd:stratagem/entries/ac8_autocannon/proj_step_aphet
execute unless entity @s run return 0
execute if score @s djzc444_pd.ac_mode matches 0 at @s run function djzc444_pd:stratagem/entries/ac8_autocannon/proj_step_aphet
execute unless entity @s run return 0
execute if score @s djzc444_pd.ac_mode matches 0 at @s run function djzc444_pd:stratagem/entries/ac8_autocannon/proj_step_aphet
execute unless entity @s run return 0

execute if score @s djzc444_pd.ac_mode matches 1 run function djzc444_pd:stratagem/entries/ac8_autocannon/proj_step_flak
execute unless entity @s run return 0
execute if score @s djzc444_pd.ac_mode matches 1 at @s run function djzc444_pd:stratagem/entries/ac8_autocannon/proj_step_flak
execute unless entity @s run return 0
execute if score @s djzc444_pd.ac_mode matches 1 at @s run function djzc444_pd:stratagem/entries/ac8_autocannon/proj_step_flak
execute unless entity @s run return 0
execute if score @s djzc444_pd.ac_mode matches 1 at @s run function djzc444_pd:stratagem/entries/ac8_autocannon/proj_step_flak
execute unless entity @s run return 0

execute if score @s djzc444_pd.ac_mode matches 2 run function djzc444_pd:stratagem/entries/ac8_autocannon/proj_step_pelican
execute unless entity @s run return 0
execute if score @s djzc444_pd.ac_mode matches 2 at @s run function djzc444_pd:stratagem/entries/ac8_autocannon/proj_step_pelican
execute unless entity @s run return 0
execute if score @s djzc444_pd.ac_mode matches 2 at @s run function djzc444_pd:stratagem/entries/ac8_autocannon/proj_step_pelican
execute unless entity @s run return 0
execute if score @s djzc444_pd.ac_mode matches 2 at @s run function djzc444_pd:stratagem/entries/ac8_autocannon/proj_step_pelican
execute unless entity @s run return 0

scoreboard players remove @s djzc444_pd.life 1
execute if score @s djzc444_pd.life matches ..0 if score @s djzc444_pd.ac_mode matches 0 at @s run function djzc444_pd:stratagem/entries/ac8_autocannon/impact_aphet
execute if score @s djzc444_pd.life matches ..0 if score @s djzc444_pd.ac_mode matches 1 at @s run function djzc444_pd:stratagem/entries/ac8_autocannon/impact_flak
execute if score @s djzc444_pd.life matches ..0 if score @s djzc444_pd.ac_mode matches 2 at @s run function djzc444_pd:stratagem/entries/ac8_autocannon/impact_pelican
