scoreboard players add #skin_clock djzc444_pd.pve_calc 1
execute if score #skin_clock djzc444_pd.pve_calc matches 5.. run function djzc444_pd:pve/bot/render
execute if score #running djzc444_pd.pve matches 1 as @e[tag=pd_bot_giant] at @s run function djzc444_pd:pve/bot/advance
execute as @e[tag=pd_bot_air] at @s run function djzc444_pd:pve/bot/fly
# 极地潜兵 PVE 防守模式每 tick 驱动（处理 trigger UI + 刷怪蛋初始化 + 对局启停 + 占点）
execute as @a[scores={djzc444_pd.pve_ui=..-1}] run scoreboard players reset @s djzc444_pd.pve_ui
execute as @a[scores={djzc444_pd.pve_ui=30}] at @s run function djzc444_pd:dialog/pve_difficulty
scoreboard players reset @a[scores={djzc444_pd.pve_ui=1..}] djzc444_pd.pve_ui
scoreboard players enable @a djzc444_pd.pve_ui

# 无条件初始化任何新生成的 PVE 怪物（保证管理员刷怪蛋在任何模式下都生效）
execute if entity @e[tag=pd_pve_new] store result score #admitted djzc444_pd.pve_calc if entity @e[tag=pd_pve_mob,tag=!pd_pve_new]
execute as @e[tag=pd_pve_new] at @s run function djzc444_pd:pve/admit

# 仅在 PVE 模式启用时运行后续逻辑
execute unless score #enabled djzc444_pd.pve matches 1 run return 0

# 自动检测宿主对局启停：0 -> 1 启动 PVE，1 -> 0 结束清理
execute unless score map djzc.map matches 1 run return run function djzc444_pd:pve/disable
execute unless score #enabled djzc444_pd.dlc matches 1 run return run function djzc444_pd:pve/disable
execute if score #running djzc444_pd.pve matches 0 if score game djzc.gameflow matches 1 run function djzc444_pd:pve/start
execute if score #running djzc444_pd.pve matches 1 unless score game djzc.gameflow matches 1 run return run function djzc444_pd:pve/disable

execute unless score api djzc.option matches 1 run return run function djzc444_pd:pve/disable
# 强制玩家留在 CT 阵营（准备期或对局中选了 T 也会立即拉回 CT）
execute as @a[team=T] run function djzc444_pd:pve/force_ct

execute unless score #running djzc444_pd.pve matches 1 run return 0

# 每 tick 检测怪物占点（与冬战原版 x_point 同速，告别 10 分钟才能占一个点的 Bug）
function djzc444_pd:pve/capture_tick
# 仅追踪本模式掠夺者发射的箭
execute as @e[type=arrow,tag=!pd_pve_projectile,nbt={inGround:0b}] at @s if entity @e[type=pillager,tag=pd_pve_mob,distance=..6] run function djzc444_pd:pve/check_arrow
execute as @e[tag=pd_pve_projectile] at @s run function djzc444_pd:pve/protect_allies

# 每 10 tick 检测一次 C/D 启动器 7m 自动解锁
execute if score #clock djzc444_pd.tick20 matches 0 run function djzc444_pd:pve/objective_tick
execute if score #clock djzc444_pd.tick20 matches 10 run function djzc444_pd:pve/objective_tick
