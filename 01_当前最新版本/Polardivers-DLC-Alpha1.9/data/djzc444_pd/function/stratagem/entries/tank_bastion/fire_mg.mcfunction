# 右键开火：同轴重机枪（400发 · 5发/s = 4 tick CD · 发射高速实体箭矢，精确沿驾驶员瞄准方向直射）
execute if score @e[type=horse,tag=pd_bastion_cur,limit=1] djzc444_pd.m_cdr matches 1.. run return 0
execute if score @e[type=horse,tag=pd_bastion_cur,limit=1] djzc444_pd.m_ar matches ..0 run title @s actionbar {text:"[堡垒] ✖ 同轴重机枪弹药已耗尽 (0/400)",color:"red"}
execute if score @e[type=horse,tag=pd_bastion_cur,limit=1] djzc444_pd.m_ar matches ..0 run playsound minecraft:block.dispenser.fail master @s ~ ~ ~ 0.8 0.9
execute if score @e[type=horse,tag=pd_bastion_cur,limit=1] djzc444_pd.m_ar matches ..0 run return 0

execute unless score debug djzc.option matches 1 run scoreboard players remove @e[type=horse,tag=pd_bastion_cur,limit=1] djzc444_pd.m_ar 1
scoreboard players set @e[type=horse,tag=pd_bastion_cur,limit=1] djzc444_pd.m_cdr 4

# 在同轴机枪口召唤高速直射箭矢，并用前方 2.4 格临时向量标记精确计算 3D Motion（无重力、不可拾取、40 tick 自动清理）
kill @e[tag=pd_b_mg_arr_new]
kill @e[tag=pd_b_mg_dir]
execute at @e[type=horse,tag=pd_bastion_cur,limit=1] rotated as @s positioned ^-0.50 ^2.37 ^3.75 run summon minecraft:arrow ~ ~ ~ {Tags:["pd_sentry_arrow","pd_b_mg_arr_new"],NoGravity:1b,damage:5.0d,pickup:0b,crit:1b}
execute at @e[type=horse,tag=pd_bastion_cur,limit=1] rotated as @s positioned ^-0.50 ^2.37 ^3.75 positioned ^ ^ ^2.4 run summon minecraft:marker ~ ~ ~ {Tags:["pd_b_mg_dir"]}

execute store result score #ax djzc444_pd.calc run data get entity @e[type=arrow,tag=pd_b_mg_arr_new,limit=1] Pos[0] 1000
execute store result score #ay djzc444_pd.calc run data get entity @e[type=arrow,tag=pd_b_mg_arr_new,limit=1] Pos[1] 1000
execute store result score #az djzc444_pd.calc run data get entity @e[type=arrow,tag=pd_b_mg_arr_new,limit=1] Pos[2] 1000
execute store result score #dx djzc444_pd.calc run data get entity @e[type=marker,tag=pd_b_mg_dir,limit=1] Pos[0] 1000
execute store result score #dy djzc444_pd.calc run data get entity @e[type=marker,tag=pd_b_mg_dir,limit=1] Pos[1] 1000
execute store result score #dz djzc444_pd.calc run data get entity @e[type=marker,tag=pd_b_mg_dir,limit=1] Pos[2] 1000
scoreboard players operation #dx djzc444_pd.calc -= #ax djzc444_pd.calc
scoreboard players operation #dy djzc444_pd.calc -= #ay djzc444_pd.calc
scoreboard players operation #dz djzc444_pd.calc -= #az djzc444_pd.calc

execute store result entity @e[type=arrow,tag=pd_b_mg_arr_new,limit=1] Motion[0] double 0.001 run scoreboard players get #dx djzc444_pd.calc
execute store result entity @e[type=arrow,tag=pd_b_mg_arr_new,limit=1] Motion[1] double 0.001 run scoreboard players get #dy djzc444_pd.calc
execute store result entity @e[type=arrow,tag=pd_b_mg_arr_new,limit=1] Motion[2] double 0.001 run scoreboard players get #dz djzc444_pd.calc
data modify entity @e[type=arrow,tag=pd_b_mg_arr_new,limit=1] Owner set from entity @s UUID
scoreboard players set @e[type=arrow,tag=pd_b_mg_arr_new,limit=1] djzc444_pd.life 40

execute at @e[type=arrow,tag=pd_b_mg_arr_new,limit=1] run particle minecraft:flame ~ ~ ~ 0.08 0.08 0.08 0.02 3 force
execute at @e[type=arrow,tag=pd_b_mg_arr_new,limit=1] run playsound minecraft:entity.firework_rocket.blast master @a[distance=..64] ~ ~ ~ 0.9 1.65

tag @e[type=arrow,tag=pd_b_mg_arr_new] remove pd_b_mg_arr_new
kill @e[tag=pd_b_mg_dir]
