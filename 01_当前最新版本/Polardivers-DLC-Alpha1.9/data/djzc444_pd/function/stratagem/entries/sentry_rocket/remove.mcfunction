# 移除 A/MLS-4X 火箭哨戒炮及其全部视觉部件。
scoreboard players operation #pd_sid djzc444_pd.sentry_id = @s djzc444_pd.sentry_id
execute as @e[tag=pd_sentry_part] if score @s djzc444_pd.sentry_id = #pd_sid djzc444_pd.sentry_id run kill @s
kill @s
