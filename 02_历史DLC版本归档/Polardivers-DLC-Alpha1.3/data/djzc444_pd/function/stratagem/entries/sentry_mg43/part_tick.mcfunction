# 每 tick：装饰件对应的 pd_sentry 装甲架若已死亡，立刻移除装饰件。
scoreboard players operation #pd_sid djzc444_pd.sentry_id = @s djzc444_pd.sentry_id
tag @e[type=armor_stand,tag=pd_sentry] remove pd_sentry_alive
execute as @e[type=armor_stand,tag=pd_sentry] if score @s djzc444_pd.sentry_id = #pd_sid djzc444_pd.sentry_id run tag @s add pd_sentry_alive
execute unless entity @e[tag=pd_sentry_alive] run kill @s
