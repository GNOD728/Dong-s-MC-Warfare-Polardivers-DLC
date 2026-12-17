# 右键开火：同轴重机枪（400发 · 5发/s = 4 tick CD · 12 伤/发高速直射射线）
execute if score @e[type=horse,tag=pd_bastion_cur,limit=1] djzc444_pd.m_cdr matches 1.. run return 0
execute if score @e[type=horse,tag=pd_bastion_cur,limit=1] djzc444_pd.m_ar matches ..0 run title @s actionbar {text:"[堡垒] ✖ 同轴重机枪弹药已耗尽 (0/400)",color:"red"}
execute if score @e[type=horse,tag=pd_bastion_cur,limit=1] djzc444_pd.m_ar matches ..0 run playsound minecraft:block.dispenser.fail master @s ~ ~ ~ 0.8 0.9
execute if score @e[type=horse,tag=pd_bastion_cur,limit=1] djzc444_pd.m_ar matches ..0 run return 0

execute unless score debug djzc.option matches 1 run scoreboard players remove @e[type=horse,tag=pd_bastion_cur,limit=1] djzc444_pd.m_ar 1
scoreboard players set @e[type=horse,tag=pd_bastion_cur,limit=1] djzc444_pd.m_cdr 4

tag @s add pd_b_mg_shooter
tag @e[tag=pd_b_mg_hit] remove pd_b_mg_hit
scoreboard players set #b_mg_step djzc444_pd.calc 64
execute at @e[type=horse,tag=pd_bastion_cur,limit=1] rotated as @s positioned ^-0.50 ^2.37 ^3.65 run particle minecraft:flame ~ ~ ~ 0.08 0.08 0.08 0.02 3 force
execute at @e[type=horse,tag=pd_bastion_cur,limit=1] rotated as @s positioned ^-0.50 ^2.37 ^3.65 run playsound minecraft:entity.firework_rocket.blast master @a[distance=..64] ~ ~ ~ 0.9 1.65
execute at @e[type=horse,tag=pd_bastion_cur,limit=1] rotated as @s positioned ^-0.50 ^2.37 ^3.65 run function djzc444_pd:stratagem/entries/tank_bastion/mg_ray
tag @s remove pd_b_mg_shooter
