execute if score @s djzc444_pd.landed matches 1 run return 0

scoreboard players set @s djzc444_pd.landed 1
scoreboard players set @s djzc444_pd.still 0
scoreboard players set @s djzc444_pd.fuse 0

execute if score @s djzc444_pd.kind matches 1 run function djzc444_pd:stratagem/entries/eagle_500kg/land
execute if score @s djzc444_pd.kind matches 2 run function djzc444_pd:stratagem/entries/sentry_mg43/land
execute if score @s djzc444_pd.kind matches 3 run function djzc444_pd:stratagem/entries/r36_eruptor/land
