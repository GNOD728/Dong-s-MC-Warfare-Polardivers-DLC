# 进攻型 · 飞鹰空袭（战备 ID = 2，序列 ↑ → ↓ →）
function djzc444_pd:stratagem/input/reset

execute unless score @s djzc444_pd.slot_r matches 2 unless score @s djzc444_pd.slot_g matches 2 unless score @s djzc444_pd.slot_b matches 2 unless score @s djzc444_pd.slot_4 matches 2 run return run function djzc444_pd:stratagem/api/reject_equip
execute unless score @s djzc444_pd.u_2 matches 0.. run scoreboard players set @s djzc444_pd.u_2 3
execute if score @s djzc444_pd.cd_2 matches 1.. run return run function djzc444_pd:stratagem/api/reject_cd
execute if score @s djzc444_pd.u_2 matches 0 run return run function djzc444_pd:stratagem/api/reject_cd

give @s minecraft:snowball[minecraft:item_model="minecraft:redstone",minecraft:custom_name={text:"飞鹰空袭",color:"red",italic:false},minecraft:lore=[{text:"右键远投 · 落地1秒横向 20×12×6 地毯轰炸",color:"gray",italic:false}],minecraft:custom_data={tags:["pd_ball_airstrike"]}] 1
scoreboard players remove @s djzc444_pd.u_2 1
execute if score @s djzc444_pd.u_2 matches 1.. run scoreboard players set @s djzc444_pd.cd_2 3
execute if score @s djzc444_pd.u_2 matches 0 run scoreboard players set @s djzc444_pd.cd_2 45

title @s actionbar {text:"✔ 已呼叫 飞鹰空袭",color:"red"}
playsound minecraft:block.beacon.activate master @s ~ ~ ~ 0.7 1.4
function djzc444_pd:stratagem/hud/refresh
