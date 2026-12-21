# 支援型 · TD-220 堡垒坦克歼击车（战备 ID = 12，序列 ← ↓ → ↓ ← ↓ ↑ ↓ ↑）
# 冷却 240 秒，单局限制 2 次；Debug 模式下无限呼叫与无冷却。
function djzc444_pd:stratagem/input/reset

execute unless score @s djzc444_pd.slot_r matches 12 unless score @s djzc444_pd.slot_g matches 12 unless score @s djzc444_pd.slot_b matches 12 unless score @s djzc444_pd.slot_4 matches 12 run return run function djzc444_pd:stratagem/api/reject_equip
execute unless score @s djzc444_pd.u_12 matches 0.. run scoreboard players set @s djzc444_pd.u_12 2
execute unless score debug djzc.option matches 1 if score @s djzc444_pd.u_12 matches 0 run title @s actionbar {text:"✖ 堡垒坦克歼击车本局次数已耗尽 (0/2)",color:"red"}
execute unless score debug djzc.option matches 1 if score @s djzc444_pd.u_12 matches 0 run playsound minecraft:block.note_block.bass master @s ~ ~ ~ 0.6 0.6
execute unless score debug djzc.option matches 1 if score @s djzc444_pd.u_12 matches 0 run return 0
execute if score @s djzc444_pd.cd_12 matches 1.. run return run function djzc444_pd:stratagem/api/reject_cd

give @s minecraft:snowball[minecraft:item_model="minecraft:lapis_lazuli",minecraft:custom_name={text:"堡垒坦克歼击车",color:"aqua",italic:false},minecraft:lore=[{text:"右键远投 · 鹈鹕号空投堡垒 (800HP甲18韧9 · 左键120mm主炮/右键机枪 · 支持双人炮手)",color:"gray",italic:false}],minecraft:custom_data={tags:["pd_ball_bastion"]}] 1
execute unless score debug djzc.option matches 1 run scoreboard players remove @s djzc444_pd.u_12 1
execute unless score debug djzc.option matches 1 run scoreboard players set @s djzc444_pd.cd_12 240

title @s actionbar {text:"✔ 已呼叫 堡垒坦克歼击车 · 鹈鹕一号待命",color:"aqua"}
playsound minecraft:block.beacon.activate master @s ~ ~ ~ 0.8 1.2
function djzc444_pd:stratagem/hud/refresh
