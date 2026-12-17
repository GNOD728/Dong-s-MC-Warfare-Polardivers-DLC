# 进攻型 · 飞鹰 500kg
# 序列：↑ → ↓ ↓ ↓
function djzc444_pd:stratagem/input/reset

execute unless score @s djzc444_pd.slot_r matches 1 run return run function djzc444_pd:stratagem/api/reject_equip
execute unless score @s djzc444_pd.uses_r matches 0.. run scoreboard players set @s djzc444_pd.uses_r 2
execute if score @s djzc444_pd.cd_r matches 1.. run return run function djzc444_pd:stratagem/api/reject_cd
execute if score @s djzc444_pd.uses_r matches 0 run return run function djzc444_pd:stratagem/api/reject_cd

give @s minecraft:snowball[minecraft:item_model="minecraft:redstone",minecraft:custom_name={text:"飞鹰 500kg",color:"red",italic:false},minecraft:lore=[{text:"右键远投 · 落地1.5秒后起爆",color:"gray",italic:false}],minecraft:custom_data={tags:["pd_ball_eagle"]}] 1

scoreboard players remove @s djzc444_pd.uses_r 1
execute if score @s djzc444_pd.uses_r matches 1 run scoreboard players set @s djzc444_pd.cd_r 3
execute if score @s djzc444_pd.uses_r matches 0 run scoreboard players set @s djzc444_pd.cd_r 60

title @s actionbar {text:"✔ 已呼叫 飞鹰 500kg",color:"gold"}
playsound minecraft:block.beacon.activate master @s ~ ~ ~ 0.7 1.4
function djzc444_pd:stratagem/hud/refresh
