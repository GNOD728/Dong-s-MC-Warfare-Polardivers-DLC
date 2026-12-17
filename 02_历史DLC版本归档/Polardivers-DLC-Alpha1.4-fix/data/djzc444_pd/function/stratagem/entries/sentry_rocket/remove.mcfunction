# 移除火箭哨戒炮及其装饰件（清空装备避免掉落）。
scoreboard players operation #pd_sid djzc444_pd.sentry_id = @s djzc444_pd.sentry_id
execute as @e[type=block_display,tag=pd_sentry_part] if score @s djzc444_pd.sentry_id = #pd_sid djzc444_pd.sentry_id run kill @s
item replace entity @s armor.head with minecraft:air
item replace entity @s armor.chest with minecraft:air
item replace entity @s armor.legs with minecraft:air
item replace entity @s armor.feet with minecraft:air
item replace entity @s weapon.mainhand with minecraft:air
item replace entity @s weapon.offhand with minecraft:air
kill @s
