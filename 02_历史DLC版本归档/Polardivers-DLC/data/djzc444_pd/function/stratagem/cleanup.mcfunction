# 战备子系统清理（由 djzc444_pd:cleanup 调用，也应在“重启冬战”时直接调用）
# 只清理运行期实体与状态，不删除玩家背包里的战备物品。

# 哨戒机枪先清空手持物再移除，避免掉落发射器。
execute as @e[type=armor_stand,tag=pd_sentry] run data merge entity @s {HandItems:[{},{}]}
kill @e[type=armor_stand,tag=pd_sentry]

kill @e[type=marker,tag=pd_proj]
kill @e[type=marker,tag=pd_fx]
kill @e[type=block_display,tag=pd_beam]
kill @e[type=arrow,tag=pd_r36_frag]
kill @e[type=egg,tag=pd_vehicle_eagle]
kill @e[type=snowball,tag=pd_vehicle_sentry]
kill @e[type=firework_rocket,tag=pd_vehicle_r36]

# 清理可能因中断而残留的临时标签/投影。
kill @e[type=marker,tag=pd_proj_marker_new]
tag @e[tag=pd_proj_new] remove pd_proj_new
tag @e[tag=pd_beam_new] remove pd_beam_new
tag @e[tag=pd_sentry_target] remove pd_sentry_target

# 隐藏并解绑个人 HUD（下一 tick 若仍是潜水员会按新代次重建）。
execute as @a[tag=pd_hud] run function djzc444_pd:stratagem/hud/hide_forget

# 运行期状态清零。
scoreboard players reset * djzc444_pd.cd_r
scoreboard players reset * djzc444_pd.cd_g
scoreboard players reset * djzc444_pd.cd_b
scoreboard players reset * djzc444_pd.uses_r
scoreboard players reset @a djzc444_pd.egg
scoreboard players reset @a djzc444_pd.snowball
scoreboard players reset @a djzc444_pd.crossbow

# --- 扩展钩子 ---
function #djzc444_pd:stratagem/cleanup
