# 支援型 · 鹈鹕-1 空中运输机（战备 ID = 14，序列 ← ↑ → ↓ ← ↑）
# 冷却 380 秒，单局无限呼叫次数；Debug 模式下无冷却与无限机炮/干扰弹。
function djzc444_pd:stratagem/input/reset

execute unless score @s djzc444_pd.slot_r matches 14 unless score @s djzc444_pd.slot_g matches 14 unless score @s djzc444_pd.slot_b matches 14 unless score @s djzc444_pd.slot_4 matches 14 run return run function djzc444_pd:stratagem/api/reject_equip
execute if score @s djzc444_pd.cd_14 matches 1.. run return run function djzc444_pd:stratagem/api/reject_cd

give @s minecraft:snowball[minecraft:item_model="minecraft:lapis_lazuli",minecraft:custom_name={text:"鹈鹕二号空中运输机",color:"aqua",italic:false},minecraft:lore=[{text:"右键远投 · 空投可驾驶鹈鹕二号 (400HP甲10韧3 · 1+4乘员 · 机鼻自动机炮75发 · 干扰弹)",color:"gray",italic:false}],minecraft:custom_data={tags:["pd_ball_pelican"]}] 1
execute unless score debug djzc.option matches 1 run scoreboard players set @s djzc444_pd.cd_14 380

title @s actionbar {text:"✔ 已呼叫 鹈鹕二号空中运输机 · 准备空投进场",color:"aqua"}
playsound minecraft:block.beacon.activate master @s ~ ~ ~ 0.8 1.2
function djzc444_pd:stratagem/hud/refresh