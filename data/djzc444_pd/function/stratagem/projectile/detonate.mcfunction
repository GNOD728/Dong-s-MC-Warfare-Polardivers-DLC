# 倒计时结束：先标记为 2（脱离倒计时循环），再交给入口结算。
scoreboard players set @s djzc444_pd.landed 2

execute if score @s djzc444_pd.kind matches 1 run function djzc444_pd:stratagem/entries/eagle_500kg/detonate
execute if score @s djzc444_pd.kind matches 2 run function djzc444_pd:stratagem/entries/sentry_mg43/deploy
execute if score @s djzc444_pd.kind matches 3 run function djzc444_pd:stratagem/entries/r36_eruptor/detonate
execute if score @s djzc444_pd.kind matches 4 run function djzc444_pd:stratagem/entries/eagle_airstrike/detonate
execute if score @s djzc444_pd.kind matches 5 run function djzc444_pd:stratagem/entries/sentry_rocket/deploy
execute if score @s djzc444_pd.kind matches 6 run function djzc444_pd:stratagem/entries/orbital_napalm/detonate
execute if score @s djzc444_pd.kind matches 7 run function djzc444_pd:stratagem/entries/mech_emancipator/detonate
execute if score @s djzc444_pd.kind matches 8 run function djzc444_pd:stratagem/entries/gas_mines/detonate
execute if score @s djzc444_pd.kind matches 9 run function djzc444_pd:stratagem/entries/tank_bastion/detonate
execute if score @s djzc444_pd.kind matches 10 run function djzc444_pd:stratagem/entries/frv_m102/detonate
execute if score @s djzc444_pd.kind matches 11 run function djzc444_pd:stratagem/entries/pelican_transport/detonate
execute if score @s djzc444_pd.kind matches 12 run function djzc444_pd:stratagem/entries/orbital_laser/detonate
execute if score @s djzc444_pd.kind matches 13 run function djzc444_pd:stratagem/entries/eagle_strafing/detonate
execute if score @s djzc444_pd.kind matches 14 run function djzc444_pd:stratagem/entries/sentry_flame/deploy

# 兜底：无论入口是否已经 kill，确保 marker 不会以 landed=2 残留。
kill @s
