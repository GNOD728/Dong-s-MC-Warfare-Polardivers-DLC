# 右键：右臂机炮开火（100 发备弹，2 发/秒 = 10 tick CD，发射 30 伤烟花火箭）
execute unless entity @e[type=horse,tag=pd_mech_cur,tag=pd_ok_ar] run playsound minecraft:block.dispenser.fail player @s ~ ~ ~ 0.8 0.6
execute unless entity @e[type=horse,tag=pd_mech_cur,tag=pd_ok_ar] run return 0
execute if score @e[type=horse,tag=pd_mech_cur,limit=1] djzc444_pd.m_cdr matches 1.. run return 0
execute if score @e[type=horse,tag=pd_mech_cur,limit=1] djzc444_pd.m_ar matches ..0 run playsound minecraft:block.dispenser.fail player @s ~ ~ ~ 0.8 1.0
execute if score @e[type=horse,tag=pd_mech_cur,limit=1] djzc444_pd.m_ar matches ..0 run return 0

scoreboard players set @e[type=horse,tag=pd_mech_cur,limit=1] djzc444_pd.m_cdr 10
execute unless score debug djzc.option matches 1 run scoreboard players remove @e[type=horse,tag=pd_mech_cur,limit=1] djzc444_pd.m_ar 1

kill @e[tag=pd_mech_ac_new]
execute anchored eyes positioned ^-1.1 ^-0.3 ^1.6 run summon minecraft:marker ~ ~ ~ {Tags:["pd_mech_ac","pd_mech_ac_new"]}
execute anchored eyes positioned ^-1.1 ^-0.3 ^1.6 run tp @e[type=marker,tag=pd_mech_ac_new,limit=1] ~ ~ ~ ~ ~
scoreboard players operation @e[type=marker,tag=pd_mech_ac_new,limit=1] djzc444_pd.owner = @s djzc444_pd.uid
scoreboard players set @e[type=marker,tag=pd_mech_ac_new,limit=1] djzc444_pd.life 40
tag @e[type=marker,tag=pd_mech_ac_new] remove pd_mech_ac_new

execute anchored eyes run particle minecraft:flame ^-1.1 ^-0.3 ^1.8 0.1 0.1 0.1 0.05 10 force
playsound minecraft:entity.firework_rocket.launch master @a[distance=..48] ~ ~ ~ 1.0 0.75
