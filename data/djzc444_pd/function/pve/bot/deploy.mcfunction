execute if entity @s[tag=pd_bot_giant] rotated ~ 0 positioned ^ ^ ^-11 positioned over motion_blocking_no_leaves if block ~ ~ ~ air if block ~ ~1 ~ air run return run function djzc444_pd:pve/bot/devastator
# Reassign a reinforcement slot instead of creating extra wave members.
execute if entity @s[tag=pd_bot_air] positioned over motion_blocking_no_leaves if block ~ ~ ~ air if block ~ ~1 ~ air run return run function djzc444_pd:pve/bot/trooper
execute unless entity @s[tag=pd_bot_air] unless entity @s[tag=pd_bot_giant] rotated ~ 0 positioned ^ ^ ^-3 if block ~ ~ ~ air if block ~ ~1 ~ air unless block ~ ~-1 ~ air run return run function djzc444_pd:pve/bot/trooper
