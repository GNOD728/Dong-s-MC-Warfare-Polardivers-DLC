# 管理员一键清理：所有炮台（哨戒机枪 + 火箭哨戒炮 + 部件 + 弹药）
scoreboard players reset @s djzc444_pd.dlc
execute as @e[type=villager,tag=pd_sentry] at @s run function djzc444_pd:stratagem/entries/sentry_mg43/remove
execute as @e[type=villager,tag=pd_rocket_sentry] at @s run function djzc444_pd:stratagem/entries/sentry_rocket/remove
kill @e[tag=pd_sentry_part]
kill @e[type=marker,tag=pd_rs_proj]
kill @e[type=firework_rocket,tag=pd_rs_rocket]
kill @e[type=arrow,tag=pd_sentry_arrow]
kill @e[type=marker,tag=pd_gas_disp]
kill @e[type=block_display,tag=pd_gd_vis]
kill @e[type=marker,tag=pd_gm_probe]
kill @e[type=marker,tag=pd_gas_mine]
kill @e[type=block_display,tag=pd_gm_vis]
kill @e[type=slime,tag=pd_gm_hb]
kill @e[type=marker,tag=pd_gas_cloud]
tellraw @a [{text:"▌ 极地潜兵 ",color:"gold"},{text:"管理员已一键清理场上所有炮台与地雷。",color:"yellow"}]
