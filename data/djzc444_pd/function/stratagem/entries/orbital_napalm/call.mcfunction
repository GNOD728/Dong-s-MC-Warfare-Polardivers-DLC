# 进攻型 · 轨道凝固汽油弹火力网（战备 ID = 7，序列 → → ↓ ← → ↑）
function djzc444_pd:stratagem/input/reset

execute unless score @s djzc444_pd.slot_r matches 7 unless score @s djzc444_pd.slot_g matches 7 unless score @s djzc444_pd.slot_b matches 7 unless score @s djzc444_pd.slot_4 matches 7 run return run function djzc444_pd:stratagem/api/reject_equip
execute if score @s djzc444_pd.cd_7 matches 1.. run return run function djzc444_pd:stratagem/api/reject_cd

give @s minecraft:snowball[minecraft:item_model="minecraft:redstone",minecraft:custom_name={text:"轨道凝固汽油弹",color:"red",italic:false},minecraft:lore=[{text:"右键远投 · 3秒预警后 15秒15发斜坠轰炸 + 10秒虚拟火海",color:"gray",italic:false}],minecraft:custom_data={tags:["pd_ball_napalm"]}] 1
scoreboard players set @s djzc444_pd.cd_7 165

title @s actionbar {text:"✔ 已呼叫 轨道凝固汽油弹",color:"red"}
advancement grant @s only djzc444_pd:polardivers/orbital_napalm_first
playsound minecraft:block.beacon.activate master @s ~ ~ ~ 0.7 1.25
function djzc444_pd:stratagem/hud/refresh
