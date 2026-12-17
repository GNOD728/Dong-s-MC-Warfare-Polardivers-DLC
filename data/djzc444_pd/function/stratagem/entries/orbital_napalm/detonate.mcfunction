# 3 秒预警结束：生成火力网调度器 marker（持续 300 tick = 15 秒），保持红色信标柱直到齐射结束。
kill @e[tag=pd_napalm_barrage_new]
summon minecraft:marker ~ ~ ~ {Tags:["pd_napalm_barrage","pd_napalm_barrage_new"]}
scoreboard players operation @e[tag=pd_napalm_barrage_new,limit=1] djzc444_pd.pid = @s djzc444_pd.pid
scoreboard players operation @e[tag=pd_napalm_barrage_new,limit=1] djzc444_pd.owner = @s djzc444_pd.owner
scoreboard players set @e[tag=pd_napalm_barrage_new,limit=1] djzc444_pd.fuse 300
tag @e[tag=pd_napalm_barrage_new] remove pd_napalm_barrage_new

playsound minecraft:entity.ender_dragon.growl master @a[distance=..80] ~ ~ ~ 0.65 0.65
kill @s
