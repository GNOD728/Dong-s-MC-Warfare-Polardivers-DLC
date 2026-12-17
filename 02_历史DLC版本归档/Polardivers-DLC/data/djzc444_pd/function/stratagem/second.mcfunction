# 战备子系统每秒驱动（由 djzc444_pd:second 调用）

# --- 冷却 ---
# 飞鹰在冷却结束前一刻补满 2 枚，避免“冷却中每秒补满”导致无限使用。
execute as @a[scores={djzc444_pd.cd_r=1}] run scoreboard players set @s djzc444_pd.uses_r 2
scoreboard players remove @a[scores={djzc444_pd.cd_r=1..}] djzc444_pd.cd_r 1
scoreboard players remove @a[scores={djzc444_pd.cd_g=1..}] djzc444_pd.cd_g 1
scoreboard players remove @a[scores={djzc444_pd.cd_b=1..}] djzc444_pd.cd_b 1
execute as @a[scores={djzc444_pd.cd_r=0,djzc444_pd.uses_r=0}] run scoreboard players set @s djzc444_pd.uses_r 2

# --- HUD ---
function djzc444_pd:stratagem/hud/refresh_all

# --- 哨戒机枪：60 RPM + 120 秒寿命 ---
execute as @e[type=armor_stand,tag=pd_sentry] at @s run function djzc444_pd:stratagem/entries/sentry_mg43/fire
scoreboard players remove @e[type=armor_stand,tag=pd_sentry,scores={djzc444_pd.life=1..}] djzc444_pd.life 1
execute as @e[type=armor_stand,tag=pd_sentry,scores={djzc444_pd.life=0}] at @s run function djzc444_pd:stratagem/entries/sentry_mg43/expire

# --- 绿色部署信标 ---
function djzc444_pd:stratagem/fx/beam_second

# --- 扩展钩子 ---
function #djzc444_pd:stratagem/second
