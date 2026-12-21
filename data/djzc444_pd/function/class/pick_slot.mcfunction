# 把 #add 战备 ID 填入第一个空槽位（1号→2号→3号→4号），防重复选择与满槽提示。
execute if score @s djzc444_pd.pick_r = #add djzc444_pd.calc run return run tellraw @s {text:"▌ 该战备已在战备槽中，请选择其他战备或一键清空。",color:"gold"}
execute if score @s djzc444_pd.pick_g = #add djzc444_pd.calc run return run tellraw @s {text:"▌ 该战备已在战备槽中，请选择其他战备或一键清空。",color:"gold"}
execute if score @s djzc444_pd.pick_b = #add djzc444_pd.calc run return run tellraw @s {text:"▌ 该战备已在战备槽中，请选择其他战备或一键清空。",color:"gold"}
execute if score @s djzc444_pd.pick_4 = #add djzc444_pd.calc run return run tellraw @s {text:"▌ 该战备已在战备槽中，请选择其他战备或一键清空。",color:"gold"}

execute if score @s djzc444_pd.pick_r matches 0 run return run scoreboard players operation @s djzc444_pd.pick_r = #add djzc444_pd.calc
execute if score @s djzc444_pd.pick_g matches 0 run return run scoreboard players operation @s djzc444_pd.pick_g = #add djzc444_pd.calc
execute if score @s djzc444_pd.pick_b matches 0 run return run scoreboard players operation @s djzc444_pd.pick_b = #add djzc444_pd.calc
execute if score @s djzc444_pd.pick_4 matches 0 run return run scoreboard players operation @s djzc444_pd.pick_4 = #add djzc444_pd.calc

tellraw @s {text:"▌ 4 个战备槽已满！请点击「一键清空所有战备」重新搭配。",color:"red"}
