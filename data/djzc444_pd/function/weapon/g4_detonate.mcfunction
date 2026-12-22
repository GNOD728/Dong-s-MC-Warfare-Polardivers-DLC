particle minecraft:explosion ~ ~ ~ 0.3 0.3 0.3 0 1 force
particle minecraft:dust{color:[0.45,0.95,0.2],scale:2.0} ~ ~0.8 ~ 3.0 0.8 3.0 0 40 force
playsound minecraft:entity.generic.explode master @a[distance=..32] ~ ~ ~ 0.7 1.4
playsound minecraft:block.fire.extinguish master @a[distance=..32] ~ ~ ~ 1.0 0.6
execute as @e[type=!minecraft:item,type=!minecraft:marker,type=!minecraft:armor_stand,type=!minecraft:block_display,type=!minecraft:item_display,type=!minecraft:text_display,type=!minecraft:experience_orb,type=!minecraft:area_effect_cloud,distance=..1.0] run damage @s 5 minecraft:explosion
summon minecraft:marker ~ ~ ~ {Tags:["pd_g_gas_cloud","pd_g_new"]}
scoreboard players set @e[type=minecraft:marker,tag=pd_g_new] djzc444_pd.g_timer 160
tag @e[type=minecraft:marker,tag=pd_g_new] remove pd_g_new
kill @s
