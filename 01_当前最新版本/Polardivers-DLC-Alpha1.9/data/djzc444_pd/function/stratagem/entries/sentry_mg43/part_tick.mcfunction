# 每 tick：视觉部件（block_display + Marker 盔甲架）对应的村民本体若已死亡，立刻销毁部件并播摧毁特效。
scoreboard players operation #pd_sid djzc444_pd.sentry_id = @s djzc444_pd.sentry_id
tag @e[type=villager,tag=pd_sentry] remove pd_sentry_alive
tag @e[type=villager,tag=pd_rocket_sentry] remove pd_sentry_alive
execute as @e[type=villager,tag=pd_sentry] if score @s djzc444_pd.sentry_id = #pd_sid djzc444_pd.sentry_id run tag @s add pd_sentry_alive
execute as @e[type=villager,tag=pd_rocket_sentry] if score @s djzc444_pd.sentry_id = #pd_sid djzc444_pd.sentry_id run tag @s add pd_sentry_alive
execute if entity @e[tag=pd_sentry_alive] run return 0

# 本体已被击毁：播放烟雾与机械损坏音效，清空盔甲架装备后销毁
execute if entity @s[tag=pd_sentry_visual] at @s run particle minecraft:explosion ~ ~1 ~ 0.3 0.4 0.3 0 2 force
execute if entity @s[tag=pd_sentry_visual] at @s run particle minecraft:smoke ~ ~1 ~ 0.35 0.5 0.35 0.04 20 force
execute if entity @s[tag=pd_sentry_visual] at @s run playsound minecraft:entity.iron_golem.death master @a[distance=..32] ~ ~ ~ 0.8 1.2
execute if entity @s[type=armor_stand] run item replace entity @s armor.head with minecraft:air
execute if entity @s[type=armor_stand] run item replace entity @s armor.chest with minecraft:air
execute if entity @s[type=armor_stand] run item replace entity @s armor.legs with minecraft:air
execute if entity @s[type=armor_stand] run item replace entity @s armor.feet with minecraft:air
execute if entity @s[type=armor_stand] run item replace entity @s weapon.mainhand with minecraft:air
execute if entity @s[type=armor_stand] run item replace entity @s weapon.offhand with minecraft:air
kill @s
