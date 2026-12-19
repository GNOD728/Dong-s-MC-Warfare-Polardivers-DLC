# 自动干扰弹系统（@s = pd_pelican_fly 本体）：检测到 28 格内敌方地空/空空导弹时自动释放，30 秒内可拦截 2 次
execute if score @s djzc444_pd.m_stomp matches 1.. run return 0
execute if score @s djzc444_pd.m_flags matches ..0 unless score debug djzc.option matches 1 run return 0

scoreboard players set #pel_threat djzc444_pd.calc 0
execute if score @s djzc444_pd.team matches 1 if entity @e[type=minecraft:snowball,tag=T_GA,distance=..28] run scoreboard players set #pel_threat djzc444_pd.calc 1
execute if score @s djzc444_pd.team matches 1 if entity @e[type=minecraft:snowball,tag=T_AA,distance=..28] run scoreboard players set #pel_threat djzc444_pd.calc 1
execute if score @s djzc444_pd.team matches 2 if entity @e[type=minecraft:snowball,tag=CT_GA,distance=..28] run scoreboard players set #pel_threat djzc444_pd.calc 1
execute if score @s djzc444_pd.team matches 2 if entity @e[type=minecraft:snowball,tag=CT_AA,distance=..28] run scoreboard players set #pel_threat djzc444_pd.calc 1
execute unless score @s djzc444_pd.team matches 1..2 if entity @e[type=minecraft:snowball,tag=AA,distance=..28] run scoreboard players set #pel_threat djzc444_pd.calc 1
execute unless score @s djzc444_pd.team matches 1..2 if entity @e[type=minecraft:snowball,tag=GF_AA,distance=..28] run scoreboard players set #pel_threat djzc444_pd.calc 1
execute unless score #pel_threat djzc444_pd.calc matches 1 run return 0

# 消耗 1 次拦截（30s = 600 tick 窗口内最多拦截 2 次，单次防抖 20 tick 防同一枚导弹连扣 2 次）
execute unless score debug djzc.option matches 1 run scoreboard players remove @s djzc444_pd.m_flags 1
execute if score @s djzc444_pd.m_cdl matches ..0 run scoreboard players set @s djzc444_pd.m_cdl 600
scoreboard players set @s djzc444_pd.m_stomp 20

# 6 方向释放冬季战场同款 jam_decoy 干扰弹（Tag: AF + 同步本机阵营）
summon minecraft:chicken ^ ^1.5 ^-2.0 {Tags:["jam_decoy","AF","pd_pel_flare_new"],PortalCooldown:100,Motion:[0.0,0.45,0.0],CustomName:{translate:"djzc.jam_chicken",fallback:"干扰弹"}}
summon minecraft:chicken ^ ^-0.5 ^-2.0 {Tags:["jam_decoy","AF","pd_pel_flare_new"],PortalCooldown:100,Motion:[0.0,-0.35,0.0],CustomName:{translate:"djzc.jam_chicken",fallback:"干扰弹"}}
summon minecraft:chicken ^3 ^0.5 ^-2.0 {Tags:["jam_decoy","AF","pd_pel_flare_new"],PortalCooldown:100,Motion:[0.55,0.1,0.0],CustomName:{translate:"djzc.jam_chicken",fallback:"干扰弹"}}
summon minecraft:chicken ^-3 ^0.5 ^-2.0 {Tags:["jam_decoy","AF","pd_pel_flare_new"],PortalCooldown:100,Motion:[-0.55,0.1,0.0],CustomName:{translate:"djzc.jam_chicken",fallback:"干扰弹"}}
summon minecraft:chicken ^ ^0.5 ^-5.0 {Tags:["jam_decoy","AF","pd_pel_flare_new"],PortalCooldown:100,Motion:[0.0,0.1,-0.55],CustomName:{translate:"djzc.jam_chicken",fallback:"干扰弹"}}
summon minecraft:chicken ^ ^0.5 ^1.5 {Tags:["jam_decoy","AF","pd_pel_flare_new"],PortalCooldown:100,Motion:[0.0,0.1,0.55],CustomName:{translate:"djzc.jam_chicken",fallback:"干扰弹"}}

execute if score @s djzc444_pd.team matches 1 run team join CT @e[tag=pd_pel_flare_new]
execute if score @s djzc444_pd.team matches 2 run team join T @e[tag=pd_pel_flare_new]
tag @e[tag=pd_pel_flare_new] remove pd_pel_flare_new

particle minecraft:firework ~ ~0.8 ~ 2.4 0.8 2.4 0.12 36 force
particle minecraft:end_rod ~ ~0.8 ~ 2.0 0.6 2.0 0.08 18 force
playsound minecraft:entity.firework_rocket.blast master @a[distance=..96] ~ ~ ~ 1.3 1.4
title @a[distance=..10] actionbar {text:"✦ 自动干扰弹已释放！来袭导弹已诱偏",color:"yellow",bold:true}
execute on passengers if entity @s[type=player] run advancement grant @s only djzc444_pd:polardivers/pelican_flare
