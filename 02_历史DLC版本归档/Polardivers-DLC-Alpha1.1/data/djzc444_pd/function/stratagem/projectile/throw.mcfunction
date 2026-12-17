# 雪球投掷分发：飞鹰 500kg 与哨戒机枪都用原版雪球，绝不使用鸡蛋。
# 先按 Item 组件里的 custom_data 精确识别；组件意外丢失时才按槽位兜底。
tag @s remove pd_threw_ok

function djzc444_pd:stratagem/projectile/throw_eagle
execute if entity @s[tag=pd_threw_ok] run return 0

function djzc444_pd:stratagem/projectile/throw_sentry
execute if entity @s[tag=pd_threw_ok] run return 0

# 兜底：只有“恰好装备了一个对应槽位”时，才认 4 格内最近的未追踪雪球。
execute if score @s djzc444_pd.slot_r matches 1 if score @s djzc444_pd.slot_g matches 0 run tag @e[type=snowball,tag=!pd_ball_tracked,distance=..4,sort=nearest,limit=1] add pd_proj_new
execute if entity @e[tag=pd_proj_new] run function djzc444_pd:stratagem/projectile/attach_eagle
execute if entity @s[tag=pd_threw_ok] run return 0

execute if score @s djzc444_pd.slot_g matches 1 if score @s djzc444_pd.slot_r matches 0 run tag @e[type=snowball,tag=!pd_ball_tracked,distance=..4,sort=nearest,limit=1] add pd_proj_new
execute if entity @e[tag=pd_proj_new] run function djzc444_pd:stratagem/projectile/attach_sentry

tag @s remove pd_threw_ok
