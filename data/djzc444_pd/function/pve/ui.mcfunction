# Only invoked through a player-issued /function.
$scoreboard players set #pve_cmd djzc444_pd.pve_calc $(id)

execute if score #pve_cmd djzc444_pd.pve_calc matches 1 unless score game djzc.gameflow matches 1 run return run function djzc444_pd:dialog/pve_enemy
execute if score #pve_cmd djzc444_pd.pve_calc matches 4..5 if score game djzc.gameflow matches 1 run return run tellraw @s {text:"对局中不能更换敌军。",color:"red"}
execute if score #pve_cmd djzc444_pd.pve_calc matches 4 run scoreboard players set #bots djzc444_pd.pve 1
execute if score #pve_cmd djzc444_pd.pve_calc matches 5 run scoreboard players set #bots djzc444_pd.pve 0
execute if score #pve_cmd djzc444_pd.pve_calc matches 4..5 run scoreboard players set api djzc.option 1
execute if score #pve_cmd djzc444_pd.pve_calc matches 4..5 run scoreboard players set #enabled djzc444_pd.dlc 1
execute if score #pve_cmd djzc444_pd.pve_calc matches 4..5 run scoreboard players set #enabled djzc444_pd.pve 1
execute if score #pve_cmd djzc444_pd.pve_calc matches 4..5 run scoreboard players set map djzc.map 1
execute if score #pve_cmd djzc444_pd.pve_calc matches 4..5 run function djzc888:map_swich
execute if score #pve_cmd djzc444_pd.pve_calc matches 4..5 as @a[team=T] run function djzc444_pd:pve/force_ct
execute if score #pve_cmd djzc444_pd.pve_calc matches 4..5 run function djzc444_pd:api/sync_slots
execute if score #pve_cmd djzc444_pd.pve_calc matches 4..5 run tellraw @a [{text:"▌ 极地潜兵 PVE ",color:"gold",bold:true},{text:"已选择「冬季战场 · PVE防守模式」！所有玩家将自动编入 CT 阵营。",color:"green"}]
execute if score #pve_cmd djzc444_pd.pve_calc matches 4..5 run function djzc444_pd:dialog/pve_difficulty

execute if score #pve_cmd djzc444_pd.pve_calc matches 2..3 run function djzc444_pd:pve/disable
execute if score #pve_cmd djzc444_pd.pve_calc matches 2..3 run tellraw @a {text:"已退出 PVE，允许自由选择 T 或 CT。",color:"aqua"}
execute if score #pve_cmd djzc444_pd.pve_calc matches 3 run function djzc444:dialog/map_selection_router

execute if score #pve_cmd djzc444_pd.pve_calc matches 11..20 run scoreboard players operation #diff djzc444_pd.pve = #pve_cmd djzc444_pd.pve_calc
execute if score #pve_cmd djzc444_pd.pve_calc matches 11..20 run scoreboard players remove #diff djzc444_pd.pve 10
execute if score #pve_cmd djzc444_pd.pve_calc matches 11..20 run function djzc444_pd:pve/diff_table
execute if score #pve_cmd djzc444_pd.pve_calc matches 11..20 if score #wave_rem djzc444_pd.pve > #duration djzc444_pd.pve run scoreboard players operation #wave_rem djzc444_pd.pve = #duration djzc444_pd.pve
execute if score #pve_cmd djzc444_pd.pve_calc matches 11..20 run function djzc444_pd:api/sync_slots
execute if score #pve_cmd djzc444_pd.pve_calc matches 11..20 run function djzc444_pd:pve/bot/labels
execute if score #pve_cmd djzc444_pd.pve_calc matches 11..20 run tellraw @a [{text:"▌ 极地潜兵 PVE ",color:"gold",bold:true},{text:"已设定难度：",color:"yellow"},{score:{name:"#diff",objective:"djzc444_pd.pve"},color:"red",bold:true},{text:" · "},{nbt:"level",storage:"djzc444_pd:pve"},{text:"（新生成的敌军生效）",color:"gray"}]

execute if score #pve_cmd djzc444_pd.pve_calc matches 30 run function djzc444_pd:dialog/pve_difficulty
