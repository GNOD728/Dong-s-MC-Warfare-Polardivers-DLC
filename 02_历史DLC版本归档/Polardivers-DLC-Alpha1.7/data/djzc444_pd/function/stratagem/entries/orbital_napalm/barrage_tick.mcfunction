# 轨道凝固汽油弹火力网：15 秒（300 tick）共 5 波 × 3 发 = 15 发（波内间隔 6 tick，波间间隔 60 tick）。
# 齐射时刻：300, 294, 288 | 240, 234, 228 | 180, 174, 168 | 120, 114, 108 | 60, 54, 48
execute if score @s djzc444_pd.fuse matches 300 run function djzc444_pd:stratagem/entries/orbital_napalm/spawn_shell
execute if score @s djzc444_pd.fuse matches 294 run function djzc444_pd:stratagem/entries/orbital_napalm/spawn_shell
execute if score @s djzc444_pd.fuse matches 288 run function djzc444_pd:stratagem/entries/orbital_napalm/spawn_shell

execute if score @s djzc444_pd.fuse matches 240 run function djzc444_pd:stratagem/entries/orbital_napalm/spawn_shell
execute if score @s djzc444_pd.fuse matches 234 run function djzc444_pd:stratagem/entries/orbital_napalm/spawn_shell
execute if score @s djzc444_pd.fuse matches 228 run function djzc444_pd:stratagem/entries/orbital_napalm/spawn_shell

execute if score @s djzc444_pd.fuse matches 180 run function djzc444_pd:stratagem/entries/orbital_napalm/spawn_shell
execute if score @s djzc444_pd.fuse matches 174 run function djzc444_pd:stratagem/entries/orbital_napalm/spawn_shell
execute if score @s djzc444_pd.fuse matches 168 run function djzc444_pd:stratagem/entries/orbital_napalm/spawn_shell

execute if score @s djzc444_pd.fuse matches 120 run function djzc444_pd:stratagem/entries/orbital_napalm/spawn_shell
execute if score @s djzc444_pd.fuse matches 114 run function djzc444_pd:stratagem/entries/orbital_napalm/spawn_shell
execute if score @s djzc444_pd.fuse matches 108 run function djzc444_pd:stratagem/entries/orbital_napalm/spawn_shell

execute if score @s djzc444_pd.fuse matches 60 run function djzc444_pd:stratagem/entries/orbital_napalm/spawn_shell
execute if score @s djzc444_pd.fuse matches 54 run function djzc444_pd:stratagem/entries/orbital_napalm/spawn_shell
execute if score @s djzc444_pd.fuse matches 48 run function djzc444_pd:stratagem/entries/orbital_napalm/spawn_shell

scoreboard players remove @s djzc444_pd.fuse 1
execute if score @s djzc444_pd.fuse matches 1.. run function djzc444_pd:stratagem/entries/eagle_500kg/beam_tick
execute if score @s djzc444_pd.fuse matches ..0 run function djzc444_pd:stratagem/fx/beam_kill
execute if score @s djzc444_pd.fuse matches ..0 run kill @s
