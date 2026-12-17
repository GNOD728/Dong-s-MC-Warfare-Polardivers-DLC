# 战备子系统每 tick 驱动（由 djzc444_pd:tick 调用）
# 1) HUD 生命周期  2) 输入采集  3) 投掷物跟踪  4) 多波空袭与火箭弹追踪  5) 哨戒与开火事件

# --- HUD 生命周期 ---
execute as @a[tag=pd_diver,gamemode=!spectator] run function djzc444_pd:stratagem/hud/ensure
execute as @a[tag=!pd_diver,tag=pd_hud] run function djzc444_pd:stratagem/hud/hide_forget
execute as @a[tag=pd_hud,gamemode=spectator] run function djzc444_pd:stratagem/hud/hide_forget

# --- 序列输入 ---
execute as @a[tag=pd_diver,gamemode=!spectator] at @s run function djzc444_pd:stratagem/input/tick

# --- 投掷物跟踪 ---
execute as @e[type=marker,tag=pd_proj,scores={djzc444_pd.landed=0}] at @s run function djzc444_pd:stratagem/projectile/tick
execute as @e[type=marker,tag=pd_proj,scores={djzc444_pd.landed=1}] at @s run function djzc444_pd:stratagem/projectile/fuse

# --- 飞鹰空袭后续波次连环轰炸 ---
execute as @e[type=marker,tag=pd_airstrike_wave] at @s run function djzc444_pd:stratagem/entries/eagle_airstrike/wave_tick

# --- 轨道凝固汽油弹火力网：15秒多波斜坠炮弹 + 10秒虚拟火海 ---
execute as @e[type=marker,tag=pd_napalm_barrage] at @s run function djzc444_pd:stratagem/entries/orbital_napalm/barrage_tick
execute as @e[type=marker,tag=pd_napalm_shell] at @s run function djzc444_pd:stratagem/entries/orbital_napalm/shell_tick
execute as @e[type=marker,tag=pd_napalm_pool] at @s run function djzc444_pd:stratagem/entries/orbital_napalm/pool_tick

# --- 火箭哨戒炮烟花弹追踪与近炸引爆 ---
execute as @e[type=marker,tag=pd_rs_proj] at @s run function djzc444_pd:stratagem/entries/sentry_rocket/rocket_tick

# --- R-36 破片与哨戒直射箭寿命：40 tick 后强制清除 ---
scoreboard players remove @e[type=arrow,tag=pd_r36_frag,scores={djzc444_pd.life=1..}] djzc444_pd.life 1
kill @e[type=arrow,tag=pd_r36_frag,scores={djzc444_pd.life=0}]
scoreboard players remove @e[type=arrow,tag=pd_sentry_arrow,scores={djzc444_pd.life=1..}] djzc444_pd.life 1
kill @e[type=arrow,tag=pd_sentry_arrow,scores={djzc444_pd.life=0}]

# --- A/MG-43 哨戒机枪：每 10 tick（0.5 秒）开火一次（120 RPM）---
execute if score #clock djzc444_pd.tick20 matches 0 as @e[type=villager,tag=pd_sentry] at @s run function djzc444_pd:stratagem/entries/sentry_mg43/fire
execute if score #clock djzc444_pd.tick20 matches 10 as @e[type=villager,tag=pd_sentry] at @s run function djzc444_pd:stratagem/entries/sentry_mg43/fire

# --- 哨戒机枪与火箭哨戒炮视觉部件（block_display + Marker 盔甲架）：对应本体已死则立刻移除 ---
execute as @e[tag=pd_sentry_part] at @s run function djzc444_pd:stratagem/entries/sentry_mg43/part_tick

# --- 雪球投掷 = 飞鹰 500kg / 飞鹰空袭 / 哨戒机枪 / 火箭哨戒炮 ---
execute as @a[tag=pd_diver,scores={djzc444_pd.snowball=1..}] at @s run function djzc444_pd:stratagem/projectile/throw
scoreboard players reset @a[scores={djzc444_pd.snowball=1..}] djzc444_pd.snowball

# --- 弩 = R-36 爆裂铳 ---
execute as @a[tag=pd_diver,scores={djzc444_pd.crossbow=1..}] at @s run function djzc444_pd:stratagem/entries/r36_eruptor/fire
scoreboard players reset @a[scores={djzc444_pd.crossbow=1..}] djzc444_pd.crossbow
