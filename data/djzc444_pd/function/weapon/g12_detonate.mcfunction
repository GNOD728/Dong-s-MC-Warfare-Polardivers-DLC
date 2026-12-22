particle minecraft:explosion_emitter ~ ~ ~ 0 0 0 0 1 force
particle minecraft:flame ~ ~ ~ 1.8 1.2 1.8 0.12 32 force
playsound minecraft:entity.generic.explode master @a[distance=..48] ~ ~ ~ 1.4 0.9
execute as @e[type=!minecraft:item,type=!minecraft:marker,type=!minecraft:armor_stand,type=!minecraft:block_display,type=!minecraft:item_display,type=!minecraft:text_display,type=!minecraft:experience_orb,type=!minecraft:area_effect_cloud,distance=..4.0] run damage @s 65 minecraft:explosion
kill @s
