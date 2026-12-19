# 主驾驶空格发射：原版冬季战场「地对空导弹」（djzc666 SAM 追踪系统，6 发备弹，1.5s 发射间隔）
execute if score @e[type=horse,tag=pd_bastion_cur,limit=1] djzc444_pd.m_legs matches 1.. run return 0
execute if score @e[type=horse,tag=pd_bastion_cur,limit=1] djzc444_pd.m_flags matches ..0 run title @s actionbar {text:"[堡垒] ✖ 地对空导弹已耗尽 (0/6)",color:"red"}
execute if score @e[type=horse,tag=pd_bastion_cur,limit=1] djzc444_pd.m_flags matches ..0 run playsound minecraft:block.dispenser.fail master @s ~ ~ ~ 0.8 0.8
execute if score @e[type=horse,tag=pd_bastion_cur,limit=1] djzc444_pd.m_flags matches ..0 run return 0

execute unless score debug djzc.option matches 1 run scoreboard players remove @e[type=horse,tag=pd_bastion_cur,limit=1] djzc444_pd.m_flags 1
scoreboard players set @e[type=horse,tag=pd_bastion_cur,limit=1] djzc444_pd.m_legs 30

# 从堡垒车顶垂直发射原版冬战 djzc666 地对空导弹（自动纳入冬战防空追踪、敌方警报、干扰弹与近炸 84 伤体系）
kill @e[tag=pd_sam_new]
execute if entity @s[team=T] at @e[type=horse,tag=pd_bastion_cur,limit=1] run summon minecraft:snowball ~ ~4.8 ~ {Tags:["T_GA","GF_AA","AA","missile","pd_sam_new"],PortalCooldown:120,NoGravity:true}
execute unless entity @s[team=T] at @e[type=horse,tag=pd_bastion_cur,limit=1] run summon minecraft:snowball ~ ~4.8 ~ {Tags:["CT_GA","GF_AA","AA","missile","pd_sam_new"],PortalCooldown:120,NoGravity:true}
data modify entity @e[type=minecraft:snowball,tag=pd_sam_new,limit=1] Owner set from entity @s UUID
tag @e[type=minecraft:snowball,tag=pd_sam_new] remove pd_sam_new

execute at @e[type=horse,tag=pd_bastion_cur,limit=1] run particle minecraft:flame ~ ~4.8 ~ 0.35 0.4 0.35 0.08 18 force
execute at @e[type=horse,tag=pd_bastion_cur,limit=1] run particle minecraft:campfire_cosy_smoke ~ ~4.8 ~ 0.4 0.5 0.4 0.06 16 force
execute at @e[type=horse,tag=pd_bastion_cur,limit=1] run playsound minecraft:entity.firework_rocket.launch master @a[distance=..80] ~ ~4.8 ~ 1.4 0.75
execute at @e[type=horse,tag=pd_bastion_cur,limit=1] run playsound minecraft:block.anvil.land master @s ~ ~ ~ 0.6 1.4
title @s actionbar {text:"[堡垒] ▲ 已发射原版地对空导弹！",color:"aqua",bold:true}
advancement grant @s only djzc444_pd:polardivers/bastion_gunner
