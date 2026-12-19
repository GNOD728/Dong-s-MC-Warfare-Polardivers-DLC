# 轨道激光每 tick 驱动：28格内自动索敌追踪 (4.5 m/s = 0.225 格/tick)，每 5 tick 结算 20 直接伤（重甲+10）+ 点燃（6伤/s）
tag @e[tag=pd_ol_cand] remove pd_ol_cand
tag @e[tag=pd_ol_target] remove pd_ol_target
execute if score @s djzc444_pd.team matches 1 run tag @e[type=player,team=T,gamemode=!spectator,distance=..28] add pd_ol_cand
execute if score @s djzc444_pd.team matches 2 run tag @e[type=player,team=CT,gamemode=!spectator,distance=..28] add pd_ol_cand
execute if score @s djzc444_pd.team matches 1 run tag @e[type=#djzc444_pd:sentry_hostile,distance=..28,team=!CT] add pd_ol_cand
execute if score @s djzc444_pd.team matches 2 run tag @e[type=#djzc444_pd:sentry_hostile,distance=..28,team=!T] add pd_ol_cand
execute unless score @s djzc444_pd.team matches 1..2 run tag @e[type=#djzc444_pd:sentry_hostile,distance=..28] add pd_ol_cand
tag @e[tag=pd_ol_cand,distance=..28,sort=nearest,limit=1] add pd_ol_target
tag @e[tag=pd_ol_cand] remove pd_ol_cand

execute if entity @e[tag=pd_ol_target] facing entity @e[tag=pd_ol_target,limit=1] feet positioned ^ ^ ^0.225 run tp @s ~ ~ ~
tag @e[tag=pd_ol_target] remove pd_ol_target

# 垂直高能激光柱粒子
execute at @s run particle minecraft:dust{color:[1.0,0.35,0.05],scale:2.8} ~ ~12 ~ 0.25 12 0.25 0 24 force
execute at @s run particle minecraft:end_rod ~ ~10 ~ 0.2 10 0.2 0.01 8 force
execute at @s run particle minecraft:flame ~ ~0.4 ~ 0.6 0.25 0.6 0.03 8 force
execute if score #clock djzc444_pd.tick20 matches 0 at @s run playsound minecraft:block.beacon.ambient master @a[distance=..48] ~ ~ ~ 1.1 1.6

# 每 5 tick 结算直接伤害 (20 / 重甲+10) + 点燃
execute if score #clock djzc444_pd.tick20 matches 0 run function djzc444_pd:stratagem/entries/orbital_laser/pulse
execute if score #clock djzc444_pd.tick20 matches 5 run function djzc444_pd:stratagem/entries/orbital_laser/pulse
execute if score #clock djzc444_pd.tick20 matches 10 run function djzc444_pd:stratagem/entries/orbital_laser/pulse
execute if score #clock djzc444_pd.tick20 matches 15 run function djzc444_pd:stratagem/entries/orbital_laser/pulse

scoreboard players remove @s djzc444_pd.life 1
execute if score @s djzc444_pd.life matches ..0 run kill @s
