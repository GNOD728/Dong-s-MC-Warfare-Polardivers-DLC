# 战备子系统清理（由 djzc444_pd:cleanup 调用，也应在“重启冬战”时直接调用）
# 只清理运行期实体与状态，不删除玩家背包里的战备物品。

# 哨戒机枪与火箭哨戒炮本体与全部视觉部件移除。
execute as @e[type=villager,tag=pd_sentry] at @s run function djzc444_pd:stratagem/entries/sentry_mg43/remove
execute as @e[type=villager,tag=pd_rocket_sentry] at @s run function djzc444_pd:stratagem/entries/sentry_rocket/remove
kill @e[tag=pd_sentry_part]
kill @e[type=villager,tag=pd_sentry_new]
kill @e[type=marker,tag=pd_airstrike_wave]
kill @e[type=marker,tag=pd_napalm_barrage]
kill @e[type=marker,tag=pd_napalm_shell]
kill @e[type=marker,tag=pd_napalm_pool]
kill @e[type=marker,tag=pd_napalm_probe]
kill @e[type=marker,tag=pd_pelican]
kill @e[type=block_display,tag=pd_pelican_part]
kill @e[type=horse,tag=pd_mech]
kill @e[type=villager,tag=pd_mech_hb]
kill @e[type=block_display,tag=pd_mech_part]
kill @e[type=horse,tag=pd_bastion]
kill @e[type=villager,tag=pd_bastion_hb]
kill @e[tag=pd_bastion_sub]
kill @e[type=horse,tag=pd_bastion_gseat]
kill @e[type=block_display,tag=pd_bastion_part]
kill @e[type=interaction,tag=pd_bastion_ctrl]
kill @e[type=interaction,tag=pd_bastion_gctrl]
kill @e[type=horse,tag=pd_frv]
kill @e[type=villager,tag=pd_frv_hb]
kill @e[tag=pd_frv_sub]
kill @e[type=block_display,tag=pd_frv_part]
kill @e[type=block_display,tag=pd_frv_turret]
kill @e[type=interaction,tag=pd_frv_gctrl]
kill @e[tag=pd_pelican_fly]
kill @e[type=villager,tag=pd_pelican_hb]
kill @e[tag=pd_pelican_sub]
kill @e[type=block_display,tag=pd_pelican_fly_part]
kill @e[type=block_display,tag=pd_pelican_turret]
kill @e[type=armor_stand,tag=pd_pelican_lock]
kill @e[type=interaction,tag=pd_pelican_board]
kill @e[type=interaction,tag=pd_pelican_ctrl]
kill @e[type=interaction,tag=pd_pelican_gctrl]
kill @e[type=marker,tag=pd_b_shell]
kill @e[type=armor_stand,tag=pd_mech_lock]
kill @e[type=interaction,tag=pd_mech_ctrl]
kill @e[type=marker,tag=pd_mech_ac]
kill @e[type=marker,tag=pd_ac_proj]
kill @e[type=interaction,tag=pd_ac_ctrl]
kill @e[type=marker,tag=pd_gas_disp]
kill @e[type=block_display,tag=pd_gd_vis]
kill @e[type=marker,tag=pd_gm_probe]
kill @e[type=marker,tag=pd_gas_mine]
kill @e[type=block_display,tag=pd_gm_vis]
kill @e[type=slime,tag=pd_gm_hb]
kill @e[type=marker,tag=pd_gas_cloud]
kill @e[type=marker,tag=pd_olaser]
kill @e[type=block_display,tag=pd_olaser_vis]
kill @e[type=marker,tag=pd_strafing_wave]
kill @e[type=villager,tag=pd_flame_sentry]
kill @e[type=interaction,tag=pd_fs_ctrl]
kill @e[type=marker,tag=pd_spear_proj]
kill @e[type=arrow,tag=pd_spear_tracked]
kill @e[type=marker,tag=pd_rs_proj]
kill @e[type=firework_rocket,tag=pd_rs_rocket]

kill @e[type=marker,tag=pd_proj]
kill @e[type=marker,tag=pd_fx]
kill @e[type=block_display,tag=pd_beam]
kill @e[type=arrow,tag=pd_r36_frag]
kill @e[type=arrow,tag=pd_sentry_arrow]
kill @e[type=snowball,tag=pd_ball_tracked]
kill @e[type=firework_rocket,tag=pd_r36_tracked]

# 清理可能因中断而残留的临时标签/投影。
kill @e[type=marker,tag=pd_proj_marker_new]
kill @e[type=armor_stand,tag=pd_sentry_new]
kill @e[type=arrow,tag=pd_r36_frag_new]
kill @e[type=arrow,tag=pd_sentry_arrow_new]
tag @e[tag=pd_proj_new] remove pd_proj_new
tag @e[tag=pd_beam_new] remove pd_beam_new
tag @e[tag=pd_sentry_part_new] remove pd_sentry_part_new
tag @e[tag=pd_sentry_target] remove pd_sentry_target
tag @e[tag=pd_sentry_alive] remove pd_sentry_alive
tag @e[tag=pd_live] remove pd_live
tag @a remove pd_threw_ok

# 隐藏并解绑个人 HUD（下一 tick 若仍是潜水员会按新代次重建）。
execute as @a[tag=pd_hud] run function djzc444_pd:stratagem/hud/hide_forget

# 运行期状态清零。
scoreboard players reset * djzc444_pd.cd_1
scoreboard players reset * djzc444_pd.cd_2
scoreboard players reset * djzc444_pd.cd_3
scoreboard players reset * djzc444_pd.cd_4
scoreboard players reset * djzc444_pd.cd_5
scoreboard players reset * djzc444_pd.cd_6
scoreboard players reset * djzc444_pd.cd_7
scoreboard players reset * djzc444_pd.cd_8
scoreboard players reset * djzc444_pd.cd_9
scoreboard players reset * djzc444_pd.cd_10
scoreboard players reset * djzc444_pd.cd_11
scoreboard players reset * djzc444_pd.cd_12
scoreboard players reset * djzc444_pd.cd_13
scoreboard players reset * djzc444_pd.cd_14
scoreboard players reset * djzc444_pd.cd_15
scoreboard players reset * djzc444_pd.cd_16
scoreboard players reset * djzc444_pd.cd_17
scoreboard players reset * djzc444_pd.u_16
scoreboard players reset * djzc444_pd.u_1
scoreboard players reset * djzc444_pd.u_2
scoreboard players reset * djzc444_pd.u_8
scoreboard players reset * djzc444_pd.u_12
scoreboard players reset * djzc444_pd.cd_r
scoreboard players reset * djzc444_pd.cd_g
scoreboard players reset * djzc444_pd.cd_b
scoreboard players reset * djzc444_pd.uses_r
scoreboard players reset * djzc444_pd.pid
scoreboard players reset * djzc444_pd.sentry_id
scoreboard players reset @a djzc444_pd.snowball
scoreboard players reset @a djzc444_pd.crossbow

# --- 扩展钩子 ---
function #djzc444_pd:stratagem/cleanup
