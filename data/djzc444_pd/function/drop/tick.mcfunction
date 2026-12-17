# 高空空降全程无敌：每 tick 持续刷新抗性提升 V 与 0 倍摔落伤害；起跳后前 12 tick 宽限期内不判着陆，防止 /tp 当帧客户端残留 OnGround:1b 导致高空提前误判着陆。
effect give @s minecraft:resistance 3 4 true
attribute @s minecraft:fall_damage_multiplier base set 0.0
execute if score @s djzc444_pd.drop_invul matches 0 if predicate djzc444_pd:on_ground run return run function djzc444_pd:drop/land
execute if score @s djzc444_pd.drop_invul matches 0 if block ~ ~ ~ minecraft:water run return run function djzc444_pd:drop/land
particle minecraft:flame ~ ~1.8 ~ 0.32 0.2 0.32 0.04 10 force
particle minecraft:campfire_cosy_smoke ~ ~2 ~ 0.25 0.3 0.25 0.02 4 force
