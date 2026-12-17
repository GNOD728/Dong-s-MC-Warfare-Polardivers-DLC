tag @s remove pd_ok_ar
execute as @e[type=block_display,tag=pd_mech_arm_r] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id run kill @s
execute rotated ~ 0 run particle minecraft:explosion ^-1.2 ^1.6 ^0.2 0.2 0.2 0.2 0 2 force
execute rotated ~ 0 run particle minecraft:lava ^-1.2 ^1.6 ^0.2 0.3 0.3 0.3 0.05 12 force
playsound minecraft:entity.iron_golem.damage master @a[distance=..40] ~ ~ ~ 1.1 0.65
execute on passengers if entity @s[type=player] run tellraw @s [{text:"⚠ [解放者外骨骼] ",color:"red",bold:true},{text:"右臂机炮已被摧毁！右键无法发射。",color:"yellow"}]
