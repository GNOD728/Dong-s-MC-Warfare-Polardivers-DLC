# 防御型 · A/MG-43 哨戒机枪（战备 ID = 3，序列 ↓ ↑ → → ↑）
function djzc444_pd:stratagem/input/reset

execute unless score @s djzc444_pd.slot_r matches 3 unless score @s djzc444_pd.slot_g matches 3 unless score @s djzc444_pd.slot_b matches 3 unless score @s djzc444_pd.slot_4 matches 3 run return run function djzc444_pd:stratagem/api/reject_equip
execute if score @s djzc444_pd.cd_3 matches 1.. run return run function djzc444_pd:stratagem/api/reject_cd

give @s minecraft:snowball[minecraft:item_model="minecraft:emerald",minecraft:custom_name={text:"A/MG-43 哨戒机枪",color:"green",italic:false},minecraft:lore=[{text:"右键远投 · 落地部署 120 RPM 直射哨戒",color:"gray",italic:false}],minecraft:custom_data={tags:["pd_ball_sentry"]}] 1
scoreboard players set @s djzc444_pd.cd_3 90

title @s actionbar {text:"✔ 已呼叫 A/MG-43 哨戒机枪",color:"green"}
playsound minecraft:block.beacon.activate master @s ~ ~ ~ 0.7 1.1
function djzc444_pd:stratagem/hud/refresh
