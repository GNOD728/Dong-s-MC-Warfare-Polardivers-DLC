# 飞鹰 500kg：从刚投出的鸡蛋实体上建立跟踪标记。
# 用 Item 组件精确区分“战备蛋”和普通鸡蛋，避免误触。
tag @e[tag=pd_proj_new] remove pd_proj_new
tag @e[type=egg,nbt={Item:{components:{"minecraft:custom_data":{tags:["pd_egg_eagle"]}}}},distance=..16,sort=nearest,limit=1] add pd_proj_new
# 兼容：若投掷物组件未被保留，退化为 3 格内最近的鸡蛋。
execute unless entity @e[tag=pd_proj_new] run tag @e[type=egg,distance=..3,sort=nearest,limit=1] add pd_proj_new
execute if entity @e[tag=pd_proj_new] run function djzc444_pd:stratagem/projectile/attach_eagle
