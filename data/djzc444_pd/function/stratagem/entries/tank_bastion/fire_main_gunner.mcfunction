# 双人协同炮手左键开火：120mm 反坦克主炮（允许车头前向 ±25° 射界微调）
execute if score @e[type=horse,tag=pd_bastion_cur,limit=1] djzc444_pd.m_cdl matches 1.. run return 0
execute if score @e[type=horse,tag=pd_bastion_cur,limit=1] djzc444_pd.m_al matches ..0 run title @s actionbar {text:"[堡垒] ✖ 120mm 主炮弹药已耗尽 (0/25)",color:"red"}
execute if score @e[type=horse,tag=pd_bastion_cur,limit=1] djzc444_pd.m_al matches ..0 run playsound minecraft:block.dispenser.fail master @s ~ ~ ~ 0.8 0.7
execute if score @e[type=horse,tag=pd_bastion_cur,limit=1] djzc444_pd.m_al matches ..0 run return 0

# 计算炮手 yaw 与慢速车体朝向 orient 的最小夹角（单位 0.1°，归一化至 [-1800, 1800]）
execute store result score #g_yaw djzc444_pd.calc run data get entity @s Rotation[0] 10
scoreboard players operation #dyaw djzc444_pd.calc = #g_yaw djzc444_pd.calc
scoreboard players operation #dyaw djzc444_pd.calc -= @e[type=horse,tag=pd_bastion_cur,limit=1] djzc444_pd.orient
execute if score #dyaw djzc444_pd.calc matches 1801.. run scoreboard players remove #dyaw djzc444_pd.calc 3600
execute if score #dyaw djzc444_pd.calc matches ..-1801 run scoreboard players add #dyaw djzc444_pd.calc 3600
execute if score #dyaw djzc444_pd.calc matches 1801.. run scoreboard players remove #dyaw djzc444_pd.calc 3600
execute if score #dyaw djzc444_pd.calc matches ..-1801 run scoreboard players add #dyaw djzc444_pd.calc 3600

# 超出 ±25°（±250）射界则拦截并提示驾驶员转向车体
execute unless score #dyaw djzc444_pd.calc matches -250..250 run title @s actionbar {text:"[堡垒主炮] ✖ 超出前向 ±25° 射界！请让驾驶员转向车头",color:"red"}
execute unless score #dyaw djzc444_pd.calc matches -250..250 run playsound minecraft:block.note_block.bass master @s ~ ~ ~ 0.6 0.6
execute unless score #dyaw djzc444_pd.calc matches -250..250 run return 0

data modify storage djzc444_pd:stratagem b_aim set value {yaw:0.0f,pitch:0.0f}
data modify storage djzc444_pd:stratagem b_aim.yaw set from entity @s Rotation[0]
data modify storage djzc444_pd:stratagem b_aim.pitch set from entity @s Rotation[1]
function djzc444_pd:stratagem/entries/tank_bastion/fire_main_launch with storage djzc444_pd:stratagem b_aim
