# A/MG-43：从刚投出的雪球实体上建立跟踪标记。
tag @e[tag=pd_proj_new] remove pd_proj_new
tag @e[type=snowball,nbt={Item:{components:{"minecraft:custom_data":{tags:["pd_snowball_sentry"]}}}},distance=..16,sort=nearest,limit=1] add pd_proj_new
# 兼容：若投掷物组件未被保留，退化为 3 格内最近的雪球。
execute unless entity @e[tag=pd_proj_new] run tag @e[type=snowball,distance=..3,sort=nearest,limit=1] add pd_proj_new
execute if entity @e[tag=pd_proj_new] run function djzc444_pd:stratagem/projectile/attach_sentry
