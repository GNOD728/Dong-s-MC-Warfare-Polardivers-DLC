# 管理员一键清理：所有载具（解放者外骨骼 + 鹈鹕号 + 机炮弹）
scoreboard players reset @s djzc444_pd.dlc
kill @e[type=marker,tag=pd_pelican]
kill @e[type=block_display,tag=pd_pelican_part]
kill @e[type=horse,tag=pd_mech]
kill @e[type=villager,tag=pd_mech_hb]
kill @e[type=block_display,tag=pd_mech_part]
kill @e[type=armor_stand,tag=pd_mech_lock]
kill @e[type=interaction,tag=pd_mech_ctrl]
kill @e[type=marker,tag=pd_mech_ac]
tellraw @a [{text:"▌ 极地潜兵 ",color:"gold"},{text:"管理员已一键清理场上所有载具。",color:"yellow"}]
