# 战备子系统每秒驱动（由 djzc444_pd:second 调用）

# --- 8 件战备独立冷却递减 + 飞鹰充能补满 ---
execute as @a[scores={djzc444_pd.cd_1=1,djzc444_pd.u_1=0}] run scoreboard players set @s djzc444_pd.u_1 2
execute as @a[scores={djzc444_pd.cd_2=1,djzc444_pd.u_2=0}] run scoreboard players set @s djzc444_pd.u_2 3
execute as @a[scores={djzc444_pd.cd_16=1,djzc444_pd.u_16=0}] run scoreboard players set @s djzc444_pd.u_16 5
scoreboard players remove @a[scores={djzc444_pd.cd_1=1..}] djzc444_pd.cd_1 1
scoreboard players remove @a[scores={djzc444_pd.cd_2=1..}] djzc444_pd.cd_2 1
scoreboard players remove @a[scores={djzc444_pd.cd_3=1..}] djzc444_pd.cd_3 1
scoreboard players remove @a[scores={djzc444_pd.cd_4=1..}] djzc444_pd.cd_4 1
scoreboard players remove @a[scores={djzc444_pd.cd_5=1..}] djzc444_pd.cd_5 1
scoreboard players remove @a[scores={djzc444_pd.cd_6=1..}] djzc444_pd.cd_6 1
scoreboard players remove @a[scores={djzc444_pd.cd_7=1..}] djzc444_pd.cd_7 1
scoreboard players remove @a[scores={djzc444_pd.cd_8=1..}] djzc444_pd.cd_8 1
scoreboard players remove @a[scores={djzc444_pd.cd_9=1..}] djzc444_pd.cd_9 1
scoreboard players remove @a[scores={djzc444_pd.cd_10=1..}] djzc444_pd.cd_10 1
scoreboard players remove @a[scores={djzc444_pd.cd_11=1..}] djzc444_pd.cd_11 1
scoreboard players remove @a[scores={djzc444_pd.cd_12=1..}] djzc444_pd.cd_12 1
scoreboard players remove @a[scores={djzc444_pd.cd_13=1..}] djzc444_pd.cd_13 1
scoreboard players remove @a[scores={djzc444_pd.cd_14=1..}] djzc444_pd.cd_14 1
scoreboard players remove @a[scores={djzc444_pd.cd_15=1..}] djzc444_pd.cd_15 1
scoreboard players remove @a[scores={djzc444_pd.cd_16=1..}] djzc444_pd.cd_16 1
scoreboard players remove @a[scores={djzc444_pd.cd_17=1..}] djzc444_pd.cd_17 1

# --- HUD ---
function djzc444_pd:stratagem/hud/refresh_all

# --- A/MG-43 哨戒机枪：30 秒寿命（射击在 tick 中 120 RPM）---
scoreboard players remove @e[type=villager,tag=pd_sentry,scores={djzc444_pd.life=1..}] djzc444_pd.life 1
execute as @e[type=villager,tag=pd_sentry,scores={djzc444_pd.life=0}] at @s run function djzc444_pd:stratagem/entries/sentry_mg43/expire

# --- A/MLS-4X 火箭哨戒炮：60 RPM + 30 秒寿命 ---
execute as @e[type=villager,tag=pd_rocket_sentry] at @s run function djzc444_pd:stratagem/entries/sentry_rocket/fire
scoreboard players remove @e[type=villager,tag=pd_rocket_sentry,scores={djzc444_pd.life=1..}] djzc444_pd.life 1
execute as @e[type=villager,tag=pd_rocket_sentry,scores={djzc444_pd.life=0}] at @s run function djzc444_pd:stratagem/entries/sentry_rocket/expire
scoreboard players remove @e[type=villager,tag=pd_flame_sentry,scores={djzc444_pd.life=1..}] djzc444_pd.life 1
execute as @e[type=villager,tag=pd_flame_sentry,scores={djzc444_pd.life=0}] at @s run kill @s
execute as @e[scores={djzc444_pd.burn=1..}] run damage @s 6 minecraft:on_fire
scoreboard players remove @e[scores={djzc444_pd.burn=1..}] djzc444_pd.burn 1

# --- 信标兜底清理 ---
function djzc444_pd:stratagem/fx/beam_second

# --- 扩展钩子 ---
function #djzc444_pd:stratagem/second
