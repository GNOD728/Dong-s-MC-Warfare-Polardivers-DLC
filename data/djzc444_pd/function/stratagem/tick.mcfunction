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
execute as @e[type=marker,tag=pd_olaser] at @s run function djzc444_pd:stratagem/entries/orbital_laser/laser_tick
execute as @e[type=marker,tag=pd_strafing_wave] at @s run function djzc444_pd:stratagem/entries/eagle_strafing/wave_tick

# --- 解放者外骨骼 & 堡垒坦克歼击车：鹈鹕号空投 + 重型载具驱动 + 下车清除舱内无敌 ---
tag @a[tag=pd_in_mech] add pd_was_in_mech
tag @a remove pd_in_mech
tag @a[tag=pd_in_pelican] add pd_was_in_pelican
tag @a remove pd_in_pelican
execute as @e[type=marker,tag=pd_pelican] at @s run function djzc444_pd:stratagem/entries/mech_emancipator/pelican_tick
execute as @e[type=horse,tag=pd_mech] at @s run function djzc444_pd:stratagem/entries/mech_emancipator/mech_tick
execute as @e[type=horse,tag=pd_bastion] at @s run function djzc444_pd:stratagem/entries/tank_bastion/bastion_tick
execute as @e[type=horse,tag=pd_frv] at @s run function djzc444_pd:stratagem/entries/frv_m102/frv_tick
execute as @e[type=minecraft:happy_ghast,tag=pd_pelican_fly] at @s run function djzc444_pd:stratagem/entries/pelican_transport/pelican_tick
execute as @a[tag=pd_was_in_mech,tag=!pd_in_mech] run effect clear @s minecraft:resistance
execute as @a[tag=pd_was_in_pelican,tag=!pd_in_pelican] at @s if block ~ ~-2.0 ~ #minecraft:replaceable run effect give @s minecraft:slow_falling 20 0 true
execute as @a[tag=pd_was_in_pelican,tag=!pd_in_pelican] at @s if block ~ ~-2.0 ~ #minecraft:replaceable run tag @s add pd_pelican_bailout
tag @a remove pd_was_in_mech
tag @a remove pd_was_in_pelican
execute as @e[type=interaction,tag=pd_mech_ctrl] at @s run function djzc444_pd:stratagem/entries/mech_emancipator/ctrl_orphan_check
execute as @e[type=interaction,tag=pd_bastion_ctrl] at @s run function djzc444_pd:stratagem/entries/tank_bastion/cleanup_orphans
execute as @e[type=interaction,tag=pd_frv_gctrl] at @s run function djzc444_pd:stratagem/entries/frv_m102/cleanup_orphans
execute as @e[type=interaction,tag=pd_pelican_gctrl] at @s run function djzc444_pd:stratagem/entries/pelican_transport/cleanup_orphans
execute as @e[type=marker,tag=pd_mech_ac] at @s run function djzc444_pd:stratagem/entries/mech_emancipator/ac_tick
execute as @e[type=marker,tag=pd_b_shell] at @s run function djzc444_pd:stratagem/entries/tank_bastion/shell_tick
execute as @e[type=marker,tag=pd_ac_proj] at @s run function djzc444_pd:stratagem/entries/ac8_autocannon/proj_tick

# --- MD-8 毒气地雷 & S-11 矛枪 ---
execute as @e[type=marker,tag=pd_gas_disp] at @s run function djzc444_pd:stratagem/entries/gas_mines/dispenser_tick
execute as @e[type=marker,tag=pd_gas_mine] at @s run function djzc444_pd:stratagem/entries/gas_mines/mine_tick
execute as @e[type=marker,tag=pd_gas_cloud] at @s run function djzc444_pd:stratagem/entries/gas_mines/cloud_tick
execute as @e[type=marker,tag=pd_spear_proj] at @s run function djzc444_pd:stratagem/entries/speargun/proj_tick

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
execute if score #clock djzc444_pd.tick20 matches 0 as @e[type=villager,tag=pd_flame_sentry] at @s run function djzc444_pd:stratagem/entries/sentry_flame/fire
execute if score #clock djzc444_pd.tick20 matches 2 as @e[type=villager,tag=pd_flame_sentry] at @s run function djzc444_pd:stratagem/entries/sentry_flame/fire
execute if score #clock djzc444_pd.tick20 matches 4 as @e[type=villager,tag=pd_flame_sentry] at @s run function djzc444_pd:stratagem/entries/sentry_flame/fire
execute if score #clock djzc444_pd.tick20 matches 6 as @e[type=villager,tag=pd_flame_sentry] at @s run function djzc444_pd:stratagem/entries/sentry_flame/fire
execute if score #clock djzc444_pd.tick20 matches 8 as @e[type=villager,tag=pd_flame_sentry] at @s run function djzc444_pd:stratagem/entries/sentry_flame/fire
execute if score #clock djzc444_pd.tick20 matches 10 as @e[type=villager,tag=pd_flame_sentry] at @s run function djzc444_pd:stratagem/entries/sentry_flame/fire
execute if score #clock djzc444_pd.tick20 matches 12 as @e[type=villager,tag=pd_flame_sentry] at @s run function djzc444_pd:stratagem/entries/sentry_flame/fire
execute if score #clock djzc444_pd.tick20 matches 14 as @e[type=villager,tag=pd_flame_sentry] at @s run function djzc444_pd:stratagem/entries/sentry_flame/fire
execute if score #clock djzc444_pd.tick20 matches 16 as @e[type=villager,tag=pd_flame_sentry] at @s run function djzc444_pd:stratagem/entries/sentry_flame/fire
execute if score #clock djzc444_pd.tick20 matches 18 as @e[type=villager,tag=pd_flame_sentry] at @s run function djzc444_pd:stratagem/entries/sentry_flame/fire
execute as @e[type=interaction,tag=pd_fs_ctrl] at @s run function djzc444_pd:stratagem/entries/sentry_flame/ctrl_tick

# --- 哨戒机枪与火箭哨戒炮视觉部件（block_display + Marker 盔甲架）：对应本体已死则立刻移除 ---
execute as @e[tag=pd_sentry_part] at @s run function djzc444_pd:stratagem/entries/sentry_mg43/part_tick

# --- 雪球投掷 = 全部投掷战备（非潜兵单位拿到同样可投掷）---
execute as @a[gamemode=!spectator,scores={djzc444_pd.snowball=1..}] at @s run function djzc444_pd:stratagem/projectile/throw
scoreboard players reset @a[scores={djzc444_pd.snowball=1..}] djzc444_pd.snowball

# --- 弩 = R-36 爆裂铳 / S-11 矛枪（非潜兵单位拿到同样可发射）---
execute as @a[gamemode=!spectator,scores={djzc444_pd.crossbow=1..}] at @s run function djzc444_pd:stratagem/entries/r36_eruptor/fire
execute as @a[gamemode=!spectator,scores={djzc444_pd.crossbow=1..}] at @s run function djzc444_pd:stratagem/entries/speargun/fire
scoreboard players reset @a[scores={djzc444_pd.crossbow=1..}] djzc444_pd.crossbow
