# 毒气云 0.5s 脉冲：地雷毒云施加恶心(反胃 II)+缓慢 II（已取消失明）；矛枪毒雾施加反胃 II+失明+缓慢 II；防化服原生免疫全部 Debuff 与魔法伤。
# 载具与炮台类实体（外骨骼机甲本体/部件、哨戒机枪/火箭炮台、机器狼、矿车/铁傀儡等）标记 pd_gas_veh，毒气持续伤害统一降至 1/s（0.5/0.5s）。
tag @e[tag=pd_gas_veh] remove pd_gas_veh
tag @e[tag=pd_mech,distance=..4.5] add pd_gas_veh
tag @e[tag=pd_mech_hb,distance=..4.5] add pd_gas_veh
tag @e[tag=pd_bastion,distance=..4.5] add pd_gas_veh
tag @e[tag=pd_bastion_hb,distance=..4.5] add pd_gas_veh
tag @e[tag=pd_sentry,distance=..4.5] add pd_gas_veh
tag @e[tag=pd_rocket_sentry,distance=..4.5] add pd_gas_veh
tag @e[type=minecraft:iron_golem,distance=..4.5] add pd_gas_veh
tag @e[type=minecraft:minecart,distance=..4.5] add pd_gas_veh
tag @e[type=minecraft:happy_ghast,distance=..4.5] add pd_gas_veh
tag @e[type=minecraft:wolf,tag=GF,distance=..4.5] add pd_gas_veh

effect give @e[type=!#djzc444_pd:ray_ignore,tag=!pd_gm_hb,tag=!pd_gas_veh,distance=..4.5] minecraft:nausea 4 1 true
effect give @e[type=!#djzc444_pd:ray_ignore,tag=!pd_gm_hb,tag=!pd_gas_veh,distance=..4.5] minecraft:slowness 2 1 true
execute if score @s djzc444_pd.kind matches 2 run effect give @e[type=!#djzc444_pd:ray_ignore,tag=!pd_gm_hb,tag=!pd_gas_veh,distance=..4.5] minecraft:blindness 2 0 true

data modify storage djzc444_pd:stratagem combat set value {owner:0}
execute store result storage djzc444_pd:stratagem combat.owner int 1 run scoreboard players get @s djzc444_pd.owner
execute if score @s djzc444_pd.kind matches 1 run function djzc444_pd:stratagem/entries/gas_mines/cloud_burn_mine with storage djzc444_pd:stratagem combat
execute if score @s djzc444_pd.kind matches 2 run function djzc444_pd:stratagem/entries/gas_mines/cloud_burn_spear with storage djzc444_pd:stratagem combat
function djzc444_pd:stratagem/entries/gas_mines/cloud_burn_veh with storage djzc444_pd:stratagem combat
tag @e[tag=pd_gas_veh] remove pd_gas_veh
