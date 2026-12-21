# 支援型 · EXO-49 解放者外骨骼（战备 ID = 8，序列 ← ↓ → ↑ ← ↓ ↓）
# 冷却 180 秒，单局限制 3 次；Debug 模式下无限呼叫与无冷却。
function djzc444_pd:stratagem/input/reset

execute unless score @s djzc444_pd.slot_r matches 8 unless score @s djzc444_pd.slot_g matches 8 unless score @s djzc444_pd.slot_b matches 8 unless score @s djzc444_pd.slot_4 matches 8 run return run function djzc444_pd:stratagem/api/reject_equip
execute unless score @s djzc444_pd.u_8 matches 0.. run scoreboard players set @s djzc444_pd.u_8 3
execute unless score debug djzc.option matches 1 if score @s djzc444_pd.u_8 matches 0 run title @s actionbar {text:"✖ 解放者外骨骼本局次数已耗尽 (0/3)",color:"red"}
execute unless score debug djzc.option matches 1 if score @s djzc444_pd.u_8 matches 0 run playsound minecraft:block.note_block.bass master @s ~ ~ ~ 0.6 0.6
execute unless score debug djzc.option matches 1 if score @s djzc444_pd.u_8 matches 0 run return 0
execute if score @s djzc444_pd.cd_8 matches 1.. run return run function djzc444_pd:stratagem/api/reject_cd

give @s minecraft:snowball[minecraft:item_model="minecraft:lapis_lazuli",minecraft:custom_name={text:"解放者外骨骼",color:"aqua",italic:false},minecraft:lore=[{text:"右键远投 · 鹈鹕号空投双机炮外骨骼 (左右键开火 · Shift下机)",color:"gray",italic:false}],minecraft:custom_data={tags:["pd_ball_mech"]}] 1
execute unless score debug djzc.option matches 1 run scoreboard players remove @s djzc444_pd.u_8 1
execute unless score debug djzc.option matches 1 run scoreboard players set @s djzc444_pd.cd_8 180

title @s actionbar {text:"✔ 已呼叫 解放者外骨骼 · 鹈鹕一号待命",color:"aqua"}
playsound minecraft:block.beacon.activate master @s ~ ~ ~ 0.8 1.3
function djzc444_pd:stratagem/hud/refresh
