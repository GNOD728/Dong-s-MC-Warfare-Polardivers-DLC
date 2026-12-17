# 每秒一次：32 格内最近敌方阵营玩家，否则最近敌对生物；转向并射出 12 伤高速箭矢。
tag @e[tag=pd_sentry_target] remove pd_sentry_target

execute if score @s djzc444_pd.team matches 1 at @s run tag @e[type=player,team=T,gamemode=!spectator,distance=..32,sort=nearest,limit=1] add pd_sentry_target
execute if score @s djzc444_pd.team matches 2 at @s run tag @e[type=player,team=CT,gamemode=!spectator,distance=..32,sort=nearest,limit=1] add pd_sentry_target
execute unless entity @e[tag=pd_sentry_target] at @s run tag @e[type=#djzc444_pd:sentry_hostile,distance=..32,sort=nearest,limit=1] add pd_sentry_target
execute unless entity @e[tag=pd_sentry_target] run return 0

# 转向目标（装甲架的身体/手臂朝向会随之转动）。
execute at @s run tp @s ~ ~ ~ facing entity @e[tag=pd_sentry_target,limit=1] eyes

# 计算速度并射出真实箭矢。
function djzc444_pd:stratagem/entries/sentry_mg43/aim

execute at @s run particle minecraft:crit ~ ~1.6 ~ 0.1 0.1 0.1 0.01 4 force
execute at @e[tag=pd_sentry_target,limit=1] run particle minecraft:crit ~ ~1 ~ 0.2 0.2 0.2 0.1 6 force
playsound minecraft:entity.arrow.shoot master @a[distance=..32] ~ ~ ~ 0.8 1.2

tag @e[tag=pd_sentry_target] remove pd_sentry_target
