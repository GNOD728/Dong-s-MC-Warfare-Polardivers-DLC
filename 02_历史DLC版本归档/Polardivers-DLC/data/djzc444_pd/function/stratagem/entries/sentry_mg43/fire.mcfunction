# 每秒一次（60 RPM）：转向最近敌方玩家；没有玩家则打敌对生物。
tag @e[tag=pd_sentry_target] remove pd_sentry_target

execute if score @s djzc444_pd.team matches 1 at @s run tag @e[type=player,team=T,gamemode=!spectator,distance=..24,sort=nearest,limit=1] add pd_sentry_target
execute if score @s djzc444_pd.team matches 2 at @s run tag @e[type=player,team=CT,gamemode=!spectator,distance=..24,sort=nearest,limit=1] add pd_sentry_target
execute unless entity @e[tag=pd_sentry_target] at @s run tag @e[type=#djzc444_pd:sentry_hostile,distance=..24,sort=nearest,limit=1] add pd_sentry_target
execute unless entity @e[tag=pd_sentry_target] run return 0

execute at @s run tp @s ~ ~ ~ facing entity @e[tag=pd_sentry_target,limit=1] eyes
execute at @s run particle minecraft:crit ~ ~1.5 ~ 0.1 0.1 0.1 0.01 6 force
execute at @e[tag=pd_sentry_target,limit=1] run particle minecraft:crit ~ ~1 ~ 0.2 0.2 0.2 0.1 8 force

data modify storage djzc444_pd:stratagem combat set value {owner:0}
execute store result storage djzc444_pd:stratagem combat.owner int 1 run scoreboard players get @s djzc444_pd.owner
function djzc444_pd:stratagem/entries/sentry_mg43/shot with storage djzc444_pd:stratagem combat
playsound minecraft:entity.arrow.shoot master @a[distance=..32] ~ ~ ~ 0.8 1.2

tag @e[tag=pd_sentry_target] remove pd_sentry_target
