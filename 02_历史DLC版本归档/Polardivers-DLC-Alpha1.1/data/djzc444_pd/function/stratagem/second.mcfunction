# 战备子系统每秒驱动（由 djzc444_pd:second 调用）

# --- 冷却 ---
# 飞鹰：第一发后 3 秒间隔（uses_r=1）；两发用尽后 60 秒，冷却结束才补满 2 发。
execute as @a[scores={djzc444_pd.cd_r=1,djzc444_pd.uses_r=0}] run scoreboard players set @s djzc444_pd.uses_r 2
scoreboard players remove @a[scores={djzc444_pd.cd_r=1..}] djzc444_pd.cd_r 1
scoreboard players remove @a[scores={djzc444_pd.cd_g=1..}] djzc444_pd.cd_g 1
scoreboard players remove @a[scores={djzc444_pd.cd_b=1..}] djzc444_pd.cd_b 1

# --- HUD ---
function djzc444_pd:stratagem/hud/refresh_all

# --- 哨戒机枪：60 RPM + 30 秒寿命 ---
execute as @e[type=armor_stand,tag=pd_sentry] at @s run function djzc444_pd:stratagem/entries/sentry_mg43/fire
scoreboard players remove @e[type=armor_stand,tag=pd_sentry,scores={djzc444_pd.life=1..}] djzc444_pd.life 1
execute as @e[type=armor_stand,tag=pd_sentry,scores={djzc444_pd.life=0}] at @s run function djzc444_pd:stratagem/entries/sentry_mg43/expire

# --- 信标兜底清理（正常流程由起爆/部署立即 kill，这里防止异常残留）---
function djzc444_pd:stratagem/fx/beam_second

# --- 扩展钩子 ---
function #djzc444_pd:stratagem/second
