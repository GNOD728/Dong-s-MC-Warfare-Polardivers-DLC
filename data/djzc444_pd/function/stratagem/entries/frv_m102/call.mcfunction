# 支援型 · M-102 快速侦察载具（FRV，战备 ID = 13，序列 ← ↓ → ↓ → ↓ ↑）
# 冷却 150 秒，单局无限呼叫次数；Debug 模式下无冷却与无限机枪弹药。
function djzc444_pd:stratagem/input/reset

execute unless score @s djzc444_pd.slot_r matches 13 unless score @s djzc444_pd.slot_g matches 13 unless score @s djzc444_pd.slot_b matches 13 unless score @s djzc444_pd.slot_4 matches 13 run return run function djzc444_pd:stratagem/api/reject_equip
execute if score @s djzc444_pd.cd_13 matches 1.. run return run function djzc444_pd:stratagem/api/reject_cd

give @s minecraft:snowball[minecraft:item_model="minecraft:lapis_lazuli",minecraft:custom_name={text:"M-102快速侦察载具",color:"aqua",italic:false},minecraft:lore=[{text:"右键远投 · 鹈鹕号空投 M-102 FRV (320HP甲12韧4 · 4人车组 · 车顶自动箭矢炮台300发)",color:"gray",italic:false}],minecraft:custom_data={tags:["pd_ball_frv"]}] 1
execute unless score debug djzc.option matches 1 run scoreboard players set @s djzc444_pd.cd_13 150

title @s actionbar {text:"✔ 已呼叫 M-102快速侦察载具 · 鹈鹕一号待命",color:"aqua"}
playsound minecraft:block.beacon.activate master @s ~ ~ ~ 0.8 1.25
function djzc444_pd:stratagem/hud/refresh
