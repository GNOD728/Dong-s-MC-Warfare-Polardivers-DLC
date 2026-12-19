# 单人驾驶左键开火：120mm 反坦克主炮（水平方向锁定车体正前方，俯仰角取驾驶员视角）
execute if score @e[type=horse,tag=pd_bastion_cur,limit=1] djzc444_pd.m_cdl matches 1.. run return 0
execute if score @e[type=horse,tag=pd_bastion_cur,limit=1] djzc444_pd.m_al matches ..0 run title @s actionbar {text:"[堡垒] ✖ 120mm 主炮弹药已耗尽 (0/25)",color:"red"}
execute if score @e[type=horse,tag=pd_bastion_cur,limit=1] djzc444_pd.m_al matches ..0 run playsound minecraft:block.dispenser.fail master @s ~ ~ ~ 0.8 0.7
execute if score @e[type=horse,tag=pd_bastion_cur,limit=1] djzc444_pd.m_al matches ..0 run return 0

# 获取慢速阻尼后的真实车体朝向 orient（确保主炮随重型车体慢速转向）与驾驶员 pitch
data modify storage djzc444_pd:stratagem b_aim set value {yaw:0.0f,pitch:0.0f}
execute store result storage djzc444_pd:stratagem b_aim.yaw float 0.1 run scoreboard players get @e[type=horse,tag=pd_bastion_cur,limit=1] djzc444_pd.orient
data modify storage djzc444_pd:stratagem b_aim.pitch set from entity @s Rotation[1]
function djzc444_pd:stratagem/entries/tank_bastion/fire_main_launch with storage djzc444_pd:stratagem b_aim
advancement grant @s only djzc444_pd:polardivers/bastion_gunner
