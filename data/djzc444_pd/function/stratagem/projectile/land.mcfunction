# 投掷物消失 → 落地。marker 此时停在最后的真实坐标。
execute if score @s djzc444_pd.landed matches 1.. run return 0

scoreboard players set @s djzc444_pd.landed 1
scoreboard players set @s djzc444_pd.fuse 0

execute if score @s djzc444_pd.kind matches 1 run function djzc444_pd:stratagem/entries/eagle_500kg/land
execute if score @s djzc444_pd.kind matches 2 run function djzc444_pd:stratagem/entries/sentry_mg43/land
execute if score @s djzc444_pd.kind matches 3 run function djzc444_pd:stratagem/entries/r36_eruptor/land
execute if score @s djzc444_pd.kind matches 4 run function djzc444_pd:stratagem/entries/eagle_airstrike/land
execute if score @s djzc444_pd.kind matches 5 run function djzc444_pd:stratagem/entries/sentry_rocket/land
execute if score @s djzc444_pd.kind matches 6 run function djzc444_pd:stratagem/entries/orbital_napalm/land
execute if score @s djzc444_pd.kind matches 7 run function djzc444_pd:stratagem/entries/mech_emancipator/land
execute if score @s djzc444_pd.kind matches 8 run function djzc444_pd:stratagem/entries/gas_mines/land
execute if score @s djzc444_pd.kind matches 9 run function djzc444_pd:stratagem/entries/tank_bastion/land
execute if score @s djzc444_pd.kind matches 10 run function djzc444_pd:stratagem/entries/frv_m102/land
execute if score @s djzc444_pd.kind matches 11 run function djzc444_pd:stratagem/entries/pelican_transport/land
execute if score @s djzc444_pd.kind matches 12 run function djzc444_pd:stratagem/entries/orbital_laser/land
execute if score @s djzc444_pd.kind matches 13 run function djzc444_pd:stratagem/entries/eagle_strafing/land
execute if score @s djzc444_pd.kind matches 14 run function djzc444_pd:stratagem/entries/sentry_flame/land
