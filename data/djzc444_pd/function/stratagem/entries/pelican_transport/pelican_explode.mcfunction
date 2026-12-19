# 鹈鹕-1 被击毁坠爆：解除舱内 100% 减伤并对舱内及 7 格内目标造成 50 点爆炸伤害
particle minecraft:explosion_emitter ~ ~1.5 ~ 2.2 1.2 2.2 0 4 force
particle minecraft:flame ~ ~1.2 ~ 2.4 1.4 2.4 0.16 70 force
particle minecraft:campfire_cosy_smoke ~ ~1.6 ~ 2.4 1.4 2.4 0.08 45 force
playsound minecraft:entity.generic.explode master @a[distance=..96] ~ ~ ~ 2.0 0.55
title @a[distance=..40] actionbar {text:"✖ 鹈鹕二号已被击毁殉爆！",color:"red",bold:true}

execute as @e[type=player,distance=..8,gamemode=!spectator] run tag @s remove pd_was_in_pelican
execute as @e[type=player,distance=..8,gamemode=!spectator] run tag @s remove pd_in_pelican
execute as @e[type=player,distance=..8,gamemode=!spectator] run effect clear @s minecraft:slow_falling
execute as @e[type=player,distance=..7,gamemode=!spectator] run effect clear @s minecraft:resistance
execute as @e[type=player,distance=..7,gamemode=!spectator] run damage @s 50 minecraft:explosion

execute as @e[type=villager,tag=pd_pelican_hb] if score @s djzc444_pd.mech_id = #chk_mid djzc444_pd.mech_id run kill @s
execute as @e[tag=pd_pelican_sub] if score @s djzc444_pd.mech_id = #chk_mid djzc444_pd.mech_id run kill @s
execute as @e[type=block_display,tag=pd_pelican_fly_part] if score @s djzc444_pd.mech_id = #chk_mid djzc444_pd.mech_id run kill @s
execute as @e[type=block_display,tag=pd_pelican_turret] if score @s djzc444_pd.mech_id = #chk_mid djzc444_pd.mech_id run kill @s
execute as @e[type=armor_stand,tag=pd_pelican_lock] if score @s djzc444_pd.mech_id = #chk_mid djzc444_pd.mech_id run kill @s
execute as @e[type=interaction,tag=pd_pelican_board] if score @s djzc444_pd.mech_id = #chk_mid djzc444_pd.mech_id run kill @s
execute as @e[type=interaction,tag=pd_pelican_ctrl] if score @s djzc444_pd.mech_id = #chk_mid djzc444_pd.mech_id run kill @s
execute as @e[type=interaction,tag=pd_pelican_gctrl] if score @s djzc444_pd.mech_id = #chk_mid djzc444_pd.mech_id run kill @s