# 火焰哨戒炮被摧毁殉爆检测（本体消失 → 45 点爆炸伤害 + 清理）
scoreboard players operation #chk_sid djzc444_pd.sentry_id = @s djzc444_pd.sentry_id
scoreboard players set #fs_alive djzc444_pd.calc 0
execute as @e[type=villager,tag=pd_flame_sentry] if score @s djzc444_pd.sentry_id = #chk_sid djzc444_pd.sentry_id run scoreboard players set #fs_alive djzc444_pd.calc 1
execute if score #fs_alive djzc444_pd.calc matches 1 run return 0

execute at @s run particle minecraft:explosion_emitter ~ ~1 ~ 1.0 0.8 1.0 0 2 force
execute at @s run particle minecraft:flame ~ ~0.8 ~ 1.6 1.0 1.6 0.14 45 force
execute at @s run playsound minecraft:entity.generic.explode master @a[distance=..56] ~ ~ ~ 1.5 0.7
execute at @s as @e[type=!#djzc444_pd:ray_ignore,distance=..4.5] unless entity @s[type=player,gamemode=spectator] run damage @s 45 minecraft:explosion
kill @s
