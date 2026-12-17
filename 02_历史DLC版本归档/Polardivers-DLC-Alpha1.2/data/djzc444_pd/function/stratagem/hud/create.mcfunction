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
tellraw @s [{text:"  ① 飞鹰 500kg ",color:"red"},{text:"↑→↓↓↓",color:"white"},{text:"   ② 哨戒机枪 ",color:"green"},{text:"↓↑→→↑",color:"white"},{text:"   ③ 爆裂铳 ",color:"aqua"},{text:"↓←↓↑→↓",color:"white"}]

function djzc444_pd:stratagem/hud/refresh
