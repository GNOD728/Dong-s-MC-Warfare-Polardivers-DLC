# 堡垒坦克歼击车主体被摧毁：剧烈殉爆，清理全部部件/中继受击箱/炮手座/锁定信标/捕获体！
particle minecraft:explosion_emitter ~ ~1.5 ~ 1.6 1.2 1.6 0 4 force
particle minecraft:flame ~ ~1.3 ~ 1.8 1.2 1.8 0.16 65 force
particle minecraft:campfire_cosy_smoke ~ ~1.5 ~ 1.8 1.4 1.8 0.09 45 force
playsound minecraft:entity.generic.explode master @a[distance=..80] ~ ~ ~ 2.0 0.5
title @a[distance=..28] actionbar {text:"✖ 堡垒坦克歼击车已被摧毁殉爆！",color:"red",bold:true}

execute as @e[type=villager,tag=pd_bastion_hb] if score @s djzc444_pd.mech_id = #chk_mid djzc444_pd.mech_id run kill @s
execute as @e[type=horse,tag=pd_bastion_gseat] if score @s djzc444_pd.mech_id = #chk_mid djzc444_pd.mech_id run kill @s
execute as @e[type=block_display,tag=pd_bastion_part] if score @s djzc444_pd.mech_id = #chk_mid djzc444_pd.mech_id run kill @s
execute as @e[type=armor_stand,tag=pd_mech_lock] if score @s djzc444_pd.mech_id = #chk_mid djzc444_pd.mech_id run kill @s
execute as @e[type=interaction,tag=pd_bastion_ctrl] if score @s djzc444_pd.mech_id = #chk_mid djzc444_pd.mech_id run kill @s
execute as @e[type=interaction,tag=pd_bastion_gctrl] if score @s djzc444_pd.mech_id = #chk_mid djzc444_pd.mech_id run kill @s
