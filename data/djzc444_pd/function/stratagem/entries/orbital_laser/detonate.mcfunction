# 轨道激光起爆：召唤持续 15s (300 tick) 的自动追踪激光柱
function djzc444_pd:stratagem/fx/beam_kill
kill @e[tag=pd_olaser_new]
summon minecraft:marker ~ ~ ~ {Tags:["pd_olaser","pd_olaser_new"]}
scoreboard players operation @e[type=marker,tag=pd_olaser_new,limit=1] djzc444_pd.pid = @s djzc444_pd.pid
scoreboard players operation @e[type=marker,tag=pd_olaser_new,limit=1] djzc444_pd.owner = @s djzc444_pd.owner
scoreboard players operation @e[type=marker,tag=pd_olaser_new,limit=1] djzc444_pd.team = @s djzc444_pd.team
scoreboard players set @e[type=marker,tag=pd_olaser_new,limit=1] djzc444_pd.life 300
tag @e[type=marker,tag=pd_olaser_new] remove pd_olaser_new

playsound minecraft:entity.elder_guardian.curse master @a[distance=..80] ~ ~ ~ 1.3 0.65
kill @s
