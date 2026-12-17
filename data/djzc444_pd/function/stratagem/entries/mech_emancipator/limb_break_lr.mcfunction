tag @s remove pd_ok_lr
scoreboard players remove @s djzc444_pd.m_legs 1
execute as @e[type=block_display,tag=pd_mech_leg_r] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id run kill @s
execute if score @s djzc444_pd.m_legs matches 1 run attribute @s minecraft:movement_speed base set 0.0663
execute if score @s djzc444_pd.m_legs matches ..0 run attribute @s minecraft:movement_speed base set 0.0
execute rotated ~ 0 run particle minecraft:explosion ^-0.65 ^0.5 ^ 0.2 0.2 0.2 0 2 force
playsound minecraft:entity.iron_golem.damage master @a[distance=..40] ~ ~ ~ 1.1 0.55
execute if score @s djzc444_pd.m_legs matches 1 on passengers if entity @s[type=player] run tellraw @s [{text:"⚠ [解放者外骨骼] ",color:"red",bold:true},{text:"右腿受损！移速降低 35%。",color:"yellow"}]
execute if score @s djzc444_pd.m_legs matches ..0 on passengers if entity @s[type=player] run tellraw @s [{text:"⚠ [解放者外骨骼] ",color:"red",bold:true},{text:"双腿全部损毁！机甲已无法移动（仍可原地开火）。",color:"red"}]
