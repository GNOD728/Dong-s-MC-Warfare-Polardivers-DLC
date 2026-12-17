# A/MLS-4X 火箭哨戒炮每秒索敌：40 格内最近敌方阵营玩家，否则最近敌对生物；发射 30 伤烟花火箭（带轻微散射）。
tag @e[tag=pd_sentry_target] remove pd_sentry_target

execute if score @s djzc444_pd.team matches 1 at @s run tag @e[type=player,team=T,gamemode=!spectator,distance=..40,sort=nearest,limit=1] add pd_sentry_target
execute if score @s djzc444_pd.team matches 2 at @s run tag @e[type=player,team=CT,gamemode=!spectator,distance=..40,sort=nearest,limit=1] add pd_sentry_target
execute unless entity @e[tag=pd_sentry_target] at @s run tag @e[type=#djzc444_pd:sentry_hostile,distance=..40,sort=nearest,limit=1] add pd_sentry_target
execute unless entity @e[tag=pd_sentry_target] run return 0

execute at @s run tp @s ~ ~ ~ facing entity @e[tag=pd_sentry_target,limit=1] eyes
function djzc444_pd:stratagem/entries/sentry_rocket/aim

execute at @s run particle minecraft:campfire_cosy_smoke ~ ~1.7 ~ 0.15 0.1 0.15 0.02 6 force
playsound minecraft:entity.firework_rocket.launch master @a[distance=..48] ~ ~ ~ 1.0 0.85

tag @e[tag=pd_sentry_target] remove pd_sentry_target
