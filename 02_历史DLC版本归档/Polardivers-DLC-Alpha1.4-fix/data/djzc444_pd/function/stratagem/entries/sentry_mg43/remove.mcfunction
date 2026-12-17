# 移除一台哨戒：先用 item replace 清空 1.21.11 装备槽，避免掉落装备，
# 然后按 sentry_id 一并清除两个 block_display 装饰件。
scoreboard players operation #pd_sid djzc444_pd.sentry_id = @s djzc444_pd.sentry_id

item replace entity @s weapon.mainhand with minecraft:air
item replace entity @s armor.head with minecraft:air
item replace entity @s armor.chest with minecraft:air
item replace entity @s armor.legs with minecraft:air
item replace entity @s armor.feet with minecraft:air

execute as @e[type=block_display,tag=pd_sentry_part] if score @s djzc444_pd.sentry_id = #pd_sid djzc444_pd.sentry_id run kill @s
kill @s
