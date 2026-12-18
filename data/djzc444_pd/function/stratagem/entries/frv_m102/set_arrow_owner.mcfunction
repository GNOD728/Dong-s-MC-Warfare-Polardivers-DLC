# 宏函数：将车顶箭矢 Owner 绑定至载具所有者 UUID（避免自伤并兼容原版队友免伤）
$execute if entity @a[scores={djzc444_pd.uid=$(owner)},limit=1] run data modify entity @e[type=minecraft:arrow,tag=pd_frv_arrow_new,limit=1] Owner set from entity @a[scores={djzc444_pd.uid=$(owner)},limit=1] UUID
