# 释放冬季战场同款干扰弹（6方向弹出 jam_decoy 干扰鸡，Tag: AF，加入机长队伍干扰 djzc666 防空导弹）
execute if score @e[type=horse,tag=pd_pelican_cur,limit=1] djzc444_pd.m_cdl matches 1.. run return 0
execute if score @e[type=horse,tag=pd_pelican_cur,limit=1] djzc444_pd.m_flags matches ..0 unless score debug djzc.option matches 1 run return run title @s actionbar {text:"⚠ 干扰弹已耗尽 (0/3)",color:"red"}

execute unless score debug djzc.option matches 1 run scoreboard players remove @e[type=horse,tag=pd_pelican_cur,limit=1] djzc444_pd.m_flags 1
# 15s (300 tick) 冷却
scoreboard players set @e[type=horse,tag=pd_pelican_cur,limit=1] djzc444_pd.m_cdl 300

execute at @e[type=horse,tag=pd_pelican_cur,limit=1] run summon minecraft:chicken ^ ^1.5 ^ {Tags:["jam_decoy","AF","pd_pel_flare_new"],PortalCooldown:100,Motion:[0.0,0.45,0.0],CustomName:{translate:"djzc.jam_chicken",fallback:"干扰弹"}}
execute at @e[type=horse,tag=pd_pelican_cur,limit=1] run summon minecraft:chicken ^ ^-0.5 ^ {Tags:["jam_decoy","AF","pd_pel_flare_new"],PortalCooldown:100,Motion:[0.0,-0.35,0.0],CustomName:{translate:"djzc.jam_chicken",fallback:"干扰弹"}}
execute at @e[type=horse,tag=pd_pelican_cur,limit=1] run summon minecraft:chicken ^3 ^0.5 ^ {Tags:["jam_decoy","AF","pd_pel_flare_new"],PortalCooldown:100,Motion:[0.55,0.1,0.0],CustomName:{translate:"djzc.jam_chicken",fallback:"干扰弹"}}
execute at @e[type=horse,tag=pd_pelican_cur,limit=1] run summon minecraft:chicken ^-3 ^0.5 ^ {Tags:["jam_decoy","AF","pd_pel_flare_new"],PortalCooldown:100,Motion:[-0.55,0.1,0.0],CustomName:{translate:"djzc.jam_chicken",fallback:"干扰弹"}}
execute at @e[type=horse,tag=pd_pelican_cur,limit=1] run summon minecraft:chicken ^ ^0.5 ^-3 {Tags:["jam_decoy","AF","pd_pel_flare_new"],PortalCooldown:100,Motion:[0.0,0.1,-0.55],CustomName:{translate:"djzc.jam_chicken",fallback:"干扰弹"}}
execute at @e[type=horse,tag=pd_pelican_cur,limit=1] run summon minecraft:chicken ^ ^0.5 ^3 {Tags:["jam_decoy","AF","pd_pel_flare_new"],PortalCooldown:100,Motion:[0.0,0.1,0.55],CustomName:{translate:"djzc.jam_chicken",fallback:"干扰弹"}}

execute if entity @s[team=CT] run team join CT @e[tag=pd_pel_flare_new]
execute if entity @s[team=T] run team join T @e[tag=pd_pel_flare_new]
tag @e[tag=pd_pel_flare_new] remove pd_pel_flare_new

execute at @e[type=horse,tag=pd_pelican_cur,limit=1] run particle minecraft:firework ~ ~0.5 ~ 2.2 0.8 2.2 0.12 36 force
execute at @e[type=horse,tag=pd_pelican_cur,limit=1] run particle minecraft:end_rod ~ ~0.5 ~ 1.8 0.6 1.8 0.08 18 force
execute at @e[type=horse,tag=pd_pelican_cur,limit=1] run playsound minecraft:entity.firework_rocket.blast master @a[distance=..96] ~ ~ ~ 1.3 1.4
title @s actionbar {text:"✦ 已释放干扰弹！导弹锁定已干扰",color:"yellow",bold:true}