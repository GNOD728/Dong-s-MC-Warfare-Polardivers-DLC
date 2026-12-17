# 移除 A/MG-43 哨戒机枪及其全部视觉部件。
scoreboard players operation #pd_sid djzc444_pd.sentry_id = @s djzc444_pd.sentry_id
execute as @e[tag=pd_sentry_part] if score @s djzc444_pd.sentry_id = #pd_sid djzc444_pd.sentry_id run kill @s
kill @s
