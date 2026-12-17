# 虚拟凝固汽油火海：持续 10 秒（200 tick），半径 7 格，每 4 tick 刷新贴地火海粒子，每 0.5 秒造成 12 点火焰伤害（不分敌我，零真实火方块）。
execute if score #clock djzc444_pd.tick20 matches 0 run function djzc444_pd:stratagem/entries/orbital_napalm/pool_fx
execute if score #clock djzc444_pd.tick20 matches 4 run function djzc444_pd:stratagem/entries/orbital_napalm/pool_fx
execute if score #clock djzc444_pd.tick20 matches 8 run function djzc444_pd:stratagem/entries/orbital_napalm/pool_fx
execute if score #clock djzc444_pd.tick20 matches 12 run function djzc444_pd:stratagem/entries/orbital_napalm/pool_fx
execute if score #clock djzc444_pd.tick20 matches 16 run function djzc444_pd:stratagem/entries/orbital_napalm/pool_fx

execute if score #clock djzc444_pd.tick20 matches 0 run function djzc444_pd:stratagem/entries/orbital_napalm/pool_damage
execute if score #clock djzc444_pd.tick20 matches 10 run function djzc444_pd:stratagem/entries/orbital_napalm/pool_damage

scoreboard players remove @s djzc444_pd.life 1
execute if score @s djzc444_pd.life matches ..0 run kill @s
