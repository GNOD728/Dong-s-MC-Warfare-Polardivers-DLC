scoreboard players set #clock djzc444_pd.tick20 0
execute as @e[type=husk,tag=pd_dummy] run function djzc444_pd:dummy/sync_team
execute if score game djzc.gameflow matches 1 if score 秒 djzc.time3 matches 1.. run bossbar set djzc_game:time players @a
execute if score game djzc.gameflow matches 1 if score 秒 djzc.time3 matches 1.. run bossbar set djzc_game:time visible true
function djzc444_pd:stratagem/second
