# 战备子系统每 tick 驱动（由 djzc444_pd:tick 调用）
# 1) HUD 生命周期  2) 输入采集  3) 投掷物跟踪  4) 投掷/开火事件

# --- HUD 生命周期 ---
execute as @a[tag=pd_diver,gamemode=!spectator] run function djzc444_pd:stratagem/hud/ensure
execute as @a[tag=!pd_diver,tag=pd_hud] run function djzc444_pd:stratagem/hud/hide_forget
execute as @a[tag=pd_hud,gamemode=spectator] run function djzc444_pd:stratagem/hud/hide_forget

# --- 序列输入 ---
execute as @a[tag=pd_diver,gamemode=!spectator] at @s run function djzc444_pd:stratagem/input/tick

# --- 投掷物跟踪 ---
# marker 不骑乘任何实体：只按 pid 追逐原版雪球/烟花，雪球消失后才结算落地。
execute as @e[type=marker,tag=pd_proj,scores={djzc444_pd.landed=0}] at @s run function djzc444_pd:stratagem/projectile/tick
execute as @e[type=marker,tag=pd_proj,scores={djzc444_pd.landed=1}] at @s run function djzc444_pd:stratagem/projectile/fuse

# --- R-36 破片与哨戒直射箭寿命：40 tick 后强制清除，避免无重力箭飞到天边 ---
scoreboard players remove @e[type=arrow,tag=pd_r36_frag,scores={djzc444_pd.life=1..}] djzc444_pd.life 1
kill @e[type=arrow,tag=pd_r36_frag,scores={djzc444_pd.life=0}]
scoreboard players remove @e[type=arrow,tag=pd_sentry_arrow,scores={djzc444_pd.life=1..}] djzc444_pd.life 1
kill @e[type=arrow,tag=pd_sentry_arrow,scores={djzc444_pd.life=0}]

# --- 哨戒机枪：每 10 tick（0.5 秒）开火一次（120 RPM，原来两倍射速）---
execute if score #clock djzc444_pd.tick20 matches 0 as @e[type=armor_stand,tag=pd_sentry] at @s run function djzc444_pd:stratagem/entries/sentry_mg43/fire
execute if score #clock djzc444_pd.tick20 matches 10 as @e[type=armor_stand,tag=pd_sentry] at @s run function djzc444_pd:stratagem/entries/sentry_mg43/fire

# --- 哨戒机枪装饰件：对应哨戒已死则立刻移除 ---
execute as @e[type=block_display,tag=pd_sentry_part] at @s run function djzc444_pd:stratagem/entries/sentry_mg43/part_tick

# --- 雪球投掷 = 飞鹰 500kg / A/MG-43 哨戒机枪 ---
execute as @a[tag=pd_diver,scores={djzc444_pd.snowball=1..}] at @s run function djzc444_pd:stratagem/projectile/throw
scoreboard players reset @a[scores={djzc444_pd.snowball=1..}] djzc444_pd.snowball

# --- 弩 = R-36 爆裂铳 ---
execute as @a[tag=pd_diver,scores={djzc444_pd.crossbow=1..}] at @s run function djzc444_pd:stratagem/entries/r36_eruptor/fire
scoreboard players reset @a[scores={djzc444_pd.crossbow=1..}] djzc444_pd.crossbow
