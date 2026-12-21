# 防御型 · MD-8 毒气地雷（战备 ID = 10，序列 ↓ ← ← →）
function djzc444_pd:stratagem/input/reset

execute unless score @s djzc444_pd.slot_r matches 10 unless score @s djzc444_pd.slot_g matches 10 unless score @s djzc444_pd.slot_b matches 10 unless score @s djzc444_pd.slot_4 matches 10 run return run function djzc444_pd:stratagem/api/reject_equip
execute if score @s djzc444_pd.cd_10 matches 1.. run return run function djzc444_pd:stratagem/api/reject_cd

give @s minecraft:snowball[minecraft:item_model="minecraft:emerald",minecraft:custom_name={text:"毒气地雷",color:"green",italic:false},minecraft:lore=[{text:"右键远投 · 旋转布撒 24 枚毒气地雷 (15伤/s+恶心缓慢·载具炮台1伤/s·联动防化服)",color:"gray",italic:false}],minecraft:custom_data={tags:["pd_ball_gas_mines"]}] 1
execute unless score debug djzc.option matches 1 run scoreboard players set @s djzc444_pd.cd_10 32

title @s actionbar {text:"✔ 已呼叫 毒气地雷",color:"green"}
playsound minecraft:block.beacon.activate master @s ~ ~ ~ 0.7 1.2
function djzc444_pd:stratagem/hud/refresh
