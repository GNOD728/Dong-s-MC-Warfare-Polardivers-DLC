kill @e[tag=pd_pve_projectile]
# 结束并清理 PVE 防守模式
scoreboard players set #running djzc444_pd.pve 0
scoreboard players set #wave_state djzc444_pd.pve 0
scoreboard players set #wave_rem djzc444_pd.pve 0
kill @e[tag=pd_bot_skin]
kill @e[tag=pd_pve_mob]
function djzc444_pd:pve/bait_sync
bossbar set djzc444_pd:pve_wave visible false
bossbar set djzc444_pd:pve_wave players

kill @e[type=marker,tag=pd_pve_goal]

execute if data storage djzc444_pd:pve chunks[-1] run function djzc444_pd:pve/release with storage djzc444_pd:pve chunks[-1]

scoreboard players reset @a djzc444_pd.pve_msg
