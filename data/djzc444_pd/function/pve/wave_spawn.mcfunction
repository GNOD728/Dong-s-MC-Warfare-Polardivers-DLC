# 未破防的战线保留对应 T 出生点。A/B 丢失后以新前线为起点，C 丢失后从 C 进攻 D。
data modify storage djzc444_pd:pve spawn_pool set value []
execute if score A djzc.gameflow matches 0 run data modify storage djzc444_pd:pve spawn_pool append from storage djzc:map tp_t1
execute if score B djzc.gameflow matches 0 run data modify storage djzc444_pd:pve spawn_pool append from storage djzc:map tp_t2
execute unless score C djzc.gameflow matches -1 unless score A djzc.gameflow matches 0 run function djzc444_pd:pve/front_a
execute unless score C djzc.gameflow matches -1 unless score B djzc.gameflow matches 0 run data modify storage djzc444_pd:pve spawn_pool append from storage djzc:map tp_b
execute if score C djzc.gameflow matches -1 run data modify storage djzc444_pd:pve spawn_pool append from storage djzc:map tp_c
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
