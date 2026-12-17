# 宏函数：给最新破片箭设置水平速度与受限垂直速度。
# 参数：idx（0..23）
$data modify storage djzc444_pd:stratagem frag.vec set from storage djzc444_pd:stratagem frag_dirs[$(idx)]

execute store result score #mx djzc444_pd.calc run data get storage djzc444_pd:stratagem frag.vec.vx 1000
execute store result score #mz djzc444_pd.calc run data get storage djzc444_pd:stratagem frag.vec.vz 1000

execute store result entity @e[tag=pd_r36_frag_new,limit=1] Motion[0] double 0.001 run scoreboard players get #mx djzc444_pd.calc
execute store result entity @e[tag=pd_r36_frag_new,limit=1] Motion[2] double 0.001 run scoreboard players get #mz djzc444_pd.calc
# 垂直速度严格限制在 -0.10 ~ +0.15，形成贴地高速直射。
execute store result entity @e[tag=pd_r36_frag_new,limit=1] Motion[1] double 0.001 run random value -100..150
