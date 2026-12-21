# 进攻型 · 轨道激光（战备 ID = 15，序列 → ↓ ↑ → ↓）
# 冷却 180 秒，无限使用次数；Debug 模式下无冷却。
function djzc444_pd:stratagem/input/reset

execute unless score @s djzc444_pd.slot_r matches 15 unless score @s djzc444_pd.slot_g matches 15 unless score @s djzc444_pd.slot_b matches 15 unless score @s djzc444_pd.slot_4 matches 15 run return run function djzc444_pd:stratagem/api/reject_equip
execute if score @s djzc444_pd.cd_15 matches 1.. run return run function djzc444_pd:stratagem/api/reject_cd

give @s minecraft:snowball[minecraft:item_model="minecraft:redstone",minecraft:custom_name={text:"轨道激光",color:"red",italic:false},minecraft:lore=[{text:"右键远投 · 1.5s后降下15s自动索敌激光柱 (20伤/重甲+10/点燃6伤秒 · 180sCD)",color:"gray",italic:false}],minecraft:custom_data={tags:["pd_ball_laser"]}] 1
execute unless score debug djzc.option matches 1 run scoreboard players set @s djzc444_pd.cd_15 180

title @s actionbar {text:"✔ 已呼叫 轨道激光",color:"red"}
playsound minecraft:block.beacon.activate master @s ~ ~ ~ 0.8 1.3
function djzc444_pd:stratagem/hud/refresh
