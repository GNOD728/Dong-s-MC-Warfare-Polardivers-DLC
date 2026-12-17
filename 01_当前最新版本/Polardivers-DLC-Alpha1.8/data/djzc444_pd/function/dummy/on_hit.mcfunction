scoreboard players operation #dmg djzc444_pd.calc = @s djzc444_pd.hp_prev
scoreboard players operation #dmg djzc444_pd.calc -= #hp_now djzc444_pd.calc

scoreboard players operation #di djzc444_pd.calc = #dmg djzc444_pd.calc
scoreboard players operation #di djzc444_pd.calc /= #10 djzc444_pd.const
scoreboard players operation #dd djzc444_pd.calc = #dmg djzc444_pd.calc
scoreboard players operation #dd djzc444_pd.calc %= #10 djzc444_pd.const

scoreboard players operation #hi djzc444_pd.calc = #hp_now djzc444_pd.calc
scoreboard players operation #hi djzc444_pd.calc /= #10 djzc444_pd.const
scoreboard players operation #hd djzc444_pd.calc = #hp_now djzc444_pd.calc
scoreboard players operation #hd djzc444_pd.calc %= #10 djzc444_pd.const

data modify storage djzc444_pd:dummy hit set value {di:0,dd:0,hi:0,hd:0,hm:200}
execute store result storage djzc444_pd:dummy hit.di int 1 run scoreboard players get #di djzc444_pd.calc
execute store result storage djzc444_pd:dummy hit.dd int 1 run scoreboard players get #dd djzc444_pd.calc
execute store result storage djzc444_pd:dummy hit.hi int 1 run scoreboard players get #hi djzc444_pd.calc
execute store result storage djzc444_pd:dummy hit.hd int 1 run scoreboard players get #hd djzc444_pd.calc
execute store result storage djzc444_pd:dummy hit.hm int 1 run scoreboard players get @s djzc444_pd.hp_max

function djzc444_pd:dummy/report_hit with storage djzc444_pd:dummy hit
scoreboard players operation @s djzc444_pd.hp_prev = #hp_now djzc444_pd.calc
