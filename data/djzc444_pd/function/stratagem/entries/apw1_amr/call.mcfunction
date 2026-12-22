# 支援型 · APW-1 反器材步枪（战备 ID = 6，序列 ↓ ← → ↑ ↓）
function djzc444_pd:stratagem/input/reset

execute unless score @s djzc444_pd.slot_r matches 6 unless score @s djzc444_pd.slot_g matches 6 unless score @s djzc444_pd.slot_b matches 6 unless score @s djzc444_pd.slot_4 matches 6 run return run function djzc444_pd:stratagem/api/reject_equip
execute if score @s djzc444_pd.cd_6 matches 1.. run return run function djzc444_pd:stratagem/api/reject_cd

clear @s *[minecraft:custom_data~{tags:["pd_wea_amr"]}]

give @s minecraft:warped_fungus_on_a_stick[minecraft:item_model="minecraft:fishing_rod",minecraft:custom_name={text:"APW-1 反器材步枪",color:"aqua",italic:false},minecraft:lore=[{text:"25发 · 400格穿盾 · 20伤(下界合金45伤) · 下蹲开镜",color:"gray",italic:false}],minecraft:enchantments={"djzc444:recoil":1},minecraft:custom_data={tags:["pd_wea_amr"]},minecraft:unbreakable={}]
scoreboard players set @s djzc444_pd.amr_ammo 25
scoreboard players set @s djzc444_pd.amr_cd 0
scoreboard players set @s djzc444_pd.cd_6 75

title @s actionbar {text:"✔ APW-1 反器材步枪 已投放 · 25 发",color:"aqua"}
playsound minecraft:block.beacon.activate master @s ~ ~ ~ 0.7 0.85
function djzc444_pd:stratagem/hud/refresh
