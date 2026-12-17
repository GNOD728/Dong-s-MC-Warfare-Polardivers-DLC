execute unless score @s djzc444_pd.uid matches 1.. run return 0

data modify storage djzc444_pd:stratagem hud set value {uid:0}
execute store result storage djzc444_pd:stratagem hud.uid int 1 run scoreboard players get @s djzc444_pd.uid
function djzc444_pd:stratagem/hud/create_bar with storage djzc444_pd:stratagem hud

tag @s add pd_hud
scoreboard players operation @s djzc444_pd.hud_gen = #hud_gen djzc444_pd.hud_gen
scoreboard players set @s djzc444_pd.seq_len 0
scoreboard players set @s djzc444_pd.seq_code 0
scoreboard players set @s djzc444_pd.in_lock 0

tellraw @s [{text:"▌ 极地潜兵 · 战备呼叫",color:"gold",bold:true},{text:"  手持呼叫器 + 按住 Shift 锁位；W/A/S/D = ↑/←/↓/→；松开 Shift 清除。",color:"yellow"}]
tellraw @s [{text:"  红：",color:"red"},{text:"飞鹰500kg ↑→↓↓↓ / 飞鹰空袭 ↑→↓→ / 轨道凝固汽油弹 →→↓←→↑  ",color:"white"},{text:"绿：",color:"green"},{text:"哨戒机枪 ↓↑→→↑ / 火箭哨戒炮 ↓↑→→← / 毒气地雷 ↓←←→  ",color:"white"},{text:"蓝：",color:"aqua"},{text:"爆裂铳 ↓←↓↑→↓ / 反器材步枪 ↓←→↑↓ / 解放者外骨骼 ←↓→↑←↓↓ / 机炮 ↓←↓↑↑→ / 矛枪 ↓→↓←↑→",color:"white"}]

function djzc444_pd:stratagem/hud/refresh
