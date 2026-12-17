# A/MLS-4X 火箭哨戒炮每秒索敌（60 RPM）：150 格内最近敌方阵营玩家，否则最近敌对生物；本体与视觉炮塔同步转向并发射 30 伤烟花火箭。
tag @e[tag=pd_sentry_target] remove pd_sentry_target

execute if score @s djzc444_pd.team matches 1 at @s run tag @e[type=player,team=T,gamemode=!spectator,distance=..150,sort=nearest,limit=1] add pd_sentry_target
execute if score @s djzc444_pd.team matches 2 at @s run tag @e[type=player,team=CT,gamemode=!spectator,distance=..150,sort=nearest,limit=1] add pd_sentry_target
execute unless entity @e[tag=pd_sentry_target] at @s run tag @e[type=#djzc444_pd:sentry_hostile,distance=..150,sort=nearest,limit=1] add pd_sentry_target
execute unless entity @e[tag=pd_sentry_target] run return 0

execute at @s run tp @s ~ ~ ~ facing entity @e[tag=pd_sentry_target,limit=1] eyes
scoreboard players operation #pd_sid djzc444_pd.sentry_id = @s djzc444_pd.sentry_id
execute as @e[type=armor_stand,tag=pd_sentry_visual] if score @s djzc444_pd.sentry_id = #pd_sid djzc444_pd.sentry_id at @s run tp @s ~ ~ ~ facing entity @e[tag=pd_sentry_target,limit=1] eyes

function djzc444_pd:stratagem/entries/sentry_rocket/aim

execute at @s run particle minecraft:campfire_cosy_smoke ~ ~1.7 ~ 0.15 0.1 0.15 0.02 6 force
playsound minecraft:entity.firework_rocket.launch master @a[distance=..48] ~ ~ ~ 1.0 0.85

tag @e[tag=pd_sentry_target] remove pd_sentry_target
