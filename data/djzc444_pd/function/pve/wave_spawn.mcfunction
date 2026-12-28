# 从动态出怪点池轮流刷出一只怪物
# 基础池: tp_t1, tp_t2；已被 T(怪物) 占领的点位 (A/B 为 1 或 -1，C/D 为 -1) 自动加入前线出怪点池
data modify storage djzc444_pd:pve spawn_pool set value []
data modify storage djzc444_pd:pve spawn_pool append from storage djzc:map tp_t1
data modify storage djzc444_pd:pve spawn_pool append from storage djzc:map tp_t2
execute if score A djzc.gameflow matches 1 run function djzc444_pd:pve/front_a
execute if score B djzc.gameflow matches 1 run data modify storage djzc444_pd:pve spawn_pool append from storage djzc:map tp_b
execute if score C djzc.gameflow matches -1 run data modify storage djzc444_pd:pve spawn_pool append from storage djzc:map tp_c
execute if score D djzc.gameflow matches -1 run data modify storage djzc444_pd:pve spawn_pool append from storage djzc:map tp_d

execute if score A djzc.gameflow matches -1 run function djzc444_pd:pve/front_a
execute if score B djzc.gameflow matches -1 run data modify storage djzc444_pd:pve spawn_pool append from storage djzc:map tp_b
execute store result score #pool_n djzc444_pd.pve_calc run data get storage djzc444_pd:pve spawn_pool
execute unless score #pool_n djzc444_pd.pve_calc matches 1.. run return 0
scoreboard players operation #pick_i djzc444_pd.pve_calc = #spawn_idx djzc444_pd.pve
scoreboard players operation #pick_i djzc444_pd.pve_calc %= #pool_n djzc444_pd.pve_calc
scoreboard players add #spawn_idx djzc444_pd.pve 1

execute if score #pick_i djzc444_pd.pve_calc matches 0 run data modify storage djzc444_pd:pve cur_sp set from storage djzc444_pd:pve spawn_pool[0]
execute if score #pick_i djzc444_pd.pve_calc matches 1 run data modify storage djzc444_pd:pve cur_sp set from storage djzc444_pd:pve spawn_pool[1]
execute if score #pick_i djzc444_pd.pve_calc matches 2 run data modify storage djzc444_pd:pve cur_sp set from storage djzc444_pd:pve spawn_pool[2]
execute if score #pick_i djzc444_pd.pve_calc matches 3 run data modify storage djzc444_pd:pve cur_sp set from storage djzc444_pd:pve spawn_pool[3]
execute if score #pick_i djzc444_pd.pve_calc matches 4 run data modify storage djzc444_pd:pve cur_sp set from storage djzc444_pd:pve spawn_pool[4]
execute if score #pick_i djzc444_pd.pve_calc matches 5 run data modify storage djzc444_pd:pve cur_sp set from storage djzc444_pd:pve spawn_pool[5]

function djzc444_pd:pve/spawn_at with storage djzc444_pd:pve cur_sp
