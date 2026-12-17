# 宏函数：毒气对载具与炮台类持续伤害降至 0.5 / 0.5s（= 1 秒伤，覆盖毒气地雷与矛枪毒雾，友伤+自伤开启）。
$execute if entity @a[scores={djzc444_pd.uid=$(owner)},team=CT] as @e[tag=pd_gas_veh,tag=!pd_gm_hb,team=!CT,distance=..4.5] run damage @s 0.5 minecraft:magic by @a[scores={djzc444_pd.uid=$(owner)},limit=1]
$execute if entity @a[scores={djzc444_pd.uid=$(owner)},team=CT] as @e[tag=pd_gas_veh,tag=!pd_gm_hb,team=CT,distance=..4.5] run damage @s 0.5 minecraft:magic
$execute if entity @a[scores={djzc444_pd.uid=$(owner)},team=T] as @e[tag=pd_gas_veh,tag=!pd_gm_hb,team=!T,distance=..4.5] run damage @s 0.5 minecraft:magic by @a[scores={djzc444_pd.uid=$(owner)},limit=1]
$execute if entity @a[scores={djzc444_pd.uid=$(owner)},team=T] as @e[tag=pd_gas_veh,tag=!pd_gm_hb,team=T,distance=..4.5] run damage @s 0.5 minecraft:magic
$execute if entity @a[scores={djzc444_pd.uid=$(owner)},team=] as @e[tag=pd_gas_veh,tag=!pd_gm_hb,distance=..4.5] run damage @s 0.5 minecraft:magic by @a[scores={djzc444_pd.uid=$(owner)},limit=1]
$execute unless entity @a[scores={djzc444_pd.uid=$(owner)}] as @e[tag=pd_gas_veh,tag=!pd_gm_hb,distance=..4.5] run damage @s 0.5 minecraft:magic
