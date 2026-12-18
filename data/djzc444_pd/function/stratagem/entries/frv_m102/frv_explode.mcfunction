# M-102 侦察车被摧毁殉爆：清理 71 模型部件、前/后中继箱、4 个副座、锁定信标与炮手捕获体
particle minecraft:explosion_emitter ~ ~1.2 ~ 1.2 0.8 1.2 0 3 force
particle minecraft:flame ~ ~1.0 ~ 1.4 0.9 1.4 0.14 50 force
particle minecraft:campfire_cosy_smoke ~ ~1.2 ~ 1.4 1.0 1.4 0.08 35 force
playsound minecraft:entity.generic.explode master @a[distance=..72] ~ ~ ~ 1.6 0.65
title @a[distance=..24] actionbar {text:"✖ M-102 快速侦察载具已被摧毁殉爆！",color:"red",bold:true}

execute as @e[type=villager,tag=pd_frv_hb] if score @s djzc444_pd.mech_id = #chk_mid djzc444_pd.mech_id run kill @s
execute as @e[tag=pd_frv_sub] if score @s djzc444_pd.mech_id = #chk_mid djzc444_pd.mech_id run kill @s
execute as @e[type=block_display,tag=pd_frv_part] if score @s djzc444_pd.mech_id = #chk_mid djzc444_pd.mech_id run kill @s
execute as @e[type=block_display,tag=pd_frv_turret] if score @s djzc444_pd.mech_id = #chk_mid djzc444_pd.mech_id run kill @s
execute as @e[type=armor_stand,tag=pd_mech_lock] if score @s djzc444_pd.mech_id = #chk_mid djzc444_pd.mech_id run kill @s
execute as @e[type=interaction,tag=pd_frv_gctrl] if score @s djzc444_pd.mech_id = #chk_mid djzc444_pd.mech_id run kill @s
