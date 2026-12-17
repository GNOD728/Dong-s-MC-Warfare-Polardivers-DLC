# 战备子系统每 tick 驱动（由 djzc444_pd:tick 调用）
# 1) HUD 生命周期  2) 输入采集  3) 投掷物跟踪  4) 投掷/开火事件

# --- HUD 生命周期 ---
execute as @a[tag=pd_diver,gamemode=!spectator] run function djzc444_pd:stratagem/hud/ensure
execute as @a[tag=!pd_diver,tag=pd_hud] run function djzc444_pd:stratagem/hud/hide_forget
execute as @a[tag=pd_hud,gamemode=spectator] run function djzc444_pd:stratagem/hud/hide_forget

# --- 序列输入 ---
execute as @a[tag=pd_diver,gamemode=!spectator] at @s run function djzc444_pd:stratagem/input/tick

# --- 投掷物跟踪 ---
execute as @e[type=marker,tag=pd_proj,scores={djzc444_pd.landed=0}] at @s run function djzc444_pd:stratagem/projectile/tick
execute as @e[type=marker,tag=pd_proj,scores={djzc444_pd.landed=1}] at @s run function djzc444_pd:stratagem/projectile/fuse

# --- 鸡蛋 = 飞鹰 500kg ---
execute as @a[tag=pd_diver,scores={djzc444_pd.egg=1..}] at @s run function djzc444_pd:stratagem/projectile/throw_eagle
scoreboard players reset @a[scores={djzc444_pd.egg=1..}] djzc444_pd.egg

# --- 雪球 = A/MG-43 哨戒机枪 ---
execute as @a[tag=pd_diver,scores={djzc444_pd.snowball=1..}] at @s run function djzc444_pd:stratagem/projectile/throw_sentry
scoreboard players reset @a[scores={djzc444_pd.snowball=1..}] djzc444_pd.snowball

# --- 弩 = R-36 爆裂铳 ---
execute as @a[tag=pd_diver,scores={djzc444_pd.crossbow=1..}] at @s run function djzc444_pd:stratagem/entries/r36_eruptor/fire
scoreboard players reset @a[scores={djzc444_pd.crossbow=1..}] djzc444_pd.crossbow
