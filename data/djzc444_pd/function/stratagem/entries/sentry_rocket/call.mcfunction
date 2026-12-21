# 防御型 · A/MLS-4X 火箭哨戒炮（战备 ID = 4，序列 ↓ ↑ → → ←）
function djzc444_pd:stratagem/input/reset

execute unless score @s djzc444_pd.slot_r matches 4 unless score @s djzc444_pd.slot_g matches 4 unless score @s djzc444_pd.slot_b matches 4 unless score @s djzc444_pd.slot_4 matches 4 run return run function djzc444_pd:stratagem/api/reject_equip
execute if score @s djzc444_pd.cd_4 matches 1.. run return run function djzc444_pd:stratagem/api/reject_cd

give @s minecraft:snowball[minecraft:item_model="minecraft:emerald",minecraft:custom_name={text:"A/MLS-4X 火箭哨戒炮",color:"green",italic:false},minecraft:lore=[{text:"右键远投 · 落地部署重型火箭哨戒（90 HP）",color:"gray",italic:false}],minecraft:custom_data={tags:["pd_ball_rocket_sentry"]}] 1
scoreboard players set @s djzc444_pd.cd_4 120

title @s actionbar {text:"✔ 已呼叫 A/MLS-4X 火箭哨戒炮",color:"green"}
playsound minecraft:block.beacon.activate master @s ~ ~ ~ 0.7 1.0
function djzc444_pd:stratagem/hud/refresh
