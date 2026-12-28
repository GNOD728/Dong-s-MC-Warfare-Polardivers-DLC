scoreboard players set #pve_cmd djzc444_pd.pve_calc 0
scoreboard players operation #pve_cmd djzc444_pd.pve_calc = @s djzc444_pd.pve_ui
scoreboard players reset @s djzc444_pd.pve_ui
scoreboard players enable @s djzc444_pd.pve_ui

execute if score #pve_cmd djzc444_pd.pve_calc matches 1 if score game djzc.gameflow matches 1 run return 0
execute if score #pve_cmd djzc444_pd.pve_calc matches 1 run scoreboard players set api djzc.option 1
execute if score #pve_cmd djzc444_pd.pve_calc matches 1 run scoreboard players set #enabled djzc444_pd.dlc 1
execute if score #pve_cmd djzc444_pd.pve_calc matches 1 run scoreboard players set #enabled djzc444_pd.pve 1
execute if score #pve_cmd djzc444_pd.pve_calc matches 1 run scoreboard players set map djzc.map 1
execute if score #pve_cmd djzc444_pd.pve_calc matches 1 run function djzc888:map_swich
execute if score #pve_cmd djzc444_pd.pve_calc matches 1 as @a[team=T] run function djzc444_pd:pve/force_ct
execute if score #pve_cmd djzc444_pd.pve_calc matches 1 run function djzc444_pd:api/sync_slots
execute if score #pve_cmd djzc444_pd.pve_calc matches 1 run tellraw @a [{text:"▌ 极地潜兵 PVE ",color:"gold",bold:true},{text:"已选择「冬季战场 · PVE防守模式」！所有玩家将自动编入 CT 阵营。",color:"green"}]
execute if score #pve_cmd djzc444_pd.pve_calc matches 1 run function djzc444_pd:dialog/pve_difficulty

execute if score #pve_cmd djzc444_pd.pve_calc matches 2 run scoreboard players set #enabled djzc444_pd.pve 0
execute if score #pve_cmd djzc444_pd.pve_calc matches 2 run function djzc444_pd:pve/stop
execute if score #pve_cmd djzc444_pd.pve_calc matches 2 run function djzc444_pd:api/sync_slots
execute if score #pve_cmd djzc444_pd.pve_calc matches 2 run tellraw @a [{text:"▌ 极地潜兵 PVE ",color:"gold",bold:true},{text:"已关闭 PVE 防守模式，恢复原版 PVP。",color:"gray"}]

execute if score #pve_cmd djzc444_pd.pve_calc matches 11..20 run scoreboard players operation #diff djzc444_pd.pve = #pve_cmd djzc444_pd.pve_calc
execute if score #pve_cmd djzc444_pd.pve_calc matches 11..20 run scoreboard players remove #diff djzc444_pd.pve 10
execute if score #pve_cmd djzc444_pd.pve_calc matches 11..20 run function djzc444_pd:pve/diff_table
execute if score #pve_cmd djzc444_pd.pve_calc matches 11..20 if score #wave_rem djzc444_pd.pve > #duration djzc444_pd.pve run scoreboard players operation #wave_rem djzc444_pd.pve = #duration djzc444_pd.pve
execute if score #pve_cmd djzc444_pd.pve_calc matches 11..20 run function djzc444_pd:api/sync_slots
execute if score #pve_cmd djzc444_pd.pve_calc matches 11..20 run tellraw @a [{text:"▌ 极地潜兵 PVE ",color:"gold",bold:true},{text:"已设定难度：",color:"yellow"},{score:{name:"#diff",objective:"djzc444_pd.pve"},color:"red",bold:true},{text:" / 10（新生成的敌军生效）",color:"gray"}]

execute if score #pve_cmd djzc444_pd.pve_calc matches 30 run function djzc444_pd:dialog/pve_difficulty
