rotate @s ~ 0
attribute @s minecraft:movement_speed modifier add djzc444_pd:firing -0.85 add_multiplied_total
data modify storage djzc444_pd:pve yaw set from entity @s Rotation[0]
execute on passengers if entity @s[tag=pd_bot_skin] run data modify entity @s Rotation[0] set from storage djzc444_pd:pve yaw
tag @s add pd_kick
tag @s add pd_held
execute on passengers if entity @s[tag=pd_recoil] run function djzc444_pd:pve/bot/ahead
particle minecraft:flame ^ ^1.5 ^1.3 0 0 0 0 1 normal
playsound minecraft:entity.blaze.shoot hostile @a[distance=..56] ~ ~ ~ 0.45 1.7
