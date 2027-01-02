# 极地潜兵 PVE 防守模式初始化
scoreboard objectives add djzc444_pd.pve dummy
scoreboard objectives add djzc444_pd.pve_ui trigger
scoreboard objectives add djzc444_pd.pve_calc dummy
scoreboard objectives add djzc444_pd.pve_lx dummy
scoreboard objectives add djzc444_pd.pve_lz dummy
scoreboard objectives add djzc444_pd.pve_stuck dummy

scoreboard players add #enabled djzc444_pd.pve 0
scoreboard players add #running djzc444_pd.pve 0
scoreboard players add #diff djzc444_pd.pve 0
execute unless score #diff djzc444_pd.pve matches 1..10 run scoreboard players set #diff djzc444_pd.pve 4
scoreboard players add #wave djzc444_pd.pve 0
scoreboard players add #wave_state djzc444_pd.pve 0
scoreboard players add #wave_rem djzc444_pd.pve 0
scoreboard players add #wave_alive djzc444_pd.pve 0
scoreboard players add #spawn_cd djzc444_pd.pve 0
scoreboard players add #spawn_interval djzc444_pd.pve 0
scoreboard players add #interm djzc444_pd.pve 0
scoreboard players add #hp_mult djzc444_pd.pve 0
scoreboard players add #duration djzc444_pd.pve 0
scoreboard players add #game_prev djzc444_pd.pve 0
scoreboard players add #spawn_idx djzc444_pd.pve 0
scoreboard players add #role_idx djzc444_pd.pve 0

# 顶部波次 BossBar
bossbar add djzc444_pd:pve_wave {"text":"PVE 防守模式","color":"red","bold":true}
bossbar set djzc444_pd:pve_wave color red
bossbar set djzc444_pd:pve_wave style notched_10
bossbar set djzc444_pd:pve_wave visible false
bossbar set djzc444_pd:pve_wave max 100
bossbar set djzc444_pd:pve_wave value 100

function djzc444_pd:pve/diff_table

execute if score #running djzc444_pd.pve matches 1 run bossbar set djzc444_pd:pve_wave visible true

execute if score #running djzc444_pd.pve matches 1 if score #wave_rem djzc444_pd.pve > #duration djzc444_pd.pve run scoreboard players operation #wave_rem djzc444_pd.pve = #duration djzc444_pd.pve

scoreboard objectives add djzc444_pd.pve_fire dummy
execute as @e[tag=pd_pve_mob] run function djzc444_pd:pve/mob_speed

# 首次升级时清除大厅遗留的旧模式标志，不干预正在运行的对局
execute unless score #round_v2 djzc444_pd.pve matches 1 unless score game djzc.gameflow matches 1 if score #enabled djzc444_pd.pve matches 1 run function djzc444_pd:pve/disable
scoreboard players set #round_v2 djzc444_pd.pve 1
scoreboard objectives add djzc444_pd.pve_msg dummy
scoreboard objectives add djzc444_pd.pve_x dummy
scoreboard objectives add djzc444_pd.pve_z dummy
scoreboard objectives add djzc444_pd.pve_idle dummy

scoreboard players add #bots djzc444_pd.pve 0

scoreboard objectives add djzc444_pd.bot_x dummy
scoreboard objectives add djzc444_pd.bot_z dummy
scoreboard objectives add djzc444_pd.bot_phase dummy
