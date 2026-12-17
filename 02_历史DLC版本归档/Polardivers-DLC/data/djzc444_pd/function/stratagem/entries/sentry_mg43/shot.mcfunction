# 宏函数：哨戒机枪单发伤害，优先把击杀记到部署者头上。
# 参数：owner（部署者 uid）
$execute if entity @a[scores={djzc444_pd.uid=$(owner)}] run damage @e[tag=pd_sentry_target,limit=1] 12 minecraft:arrow by @a[scores={djzc444_pd.uid=$(owner)},limit=1]
$execute unless entity @a[scores={djzc444_pd.uid=$(owner)}] run damage @e[tag=pd_sentry_target,limit=1] 12 minecraft:arrow
