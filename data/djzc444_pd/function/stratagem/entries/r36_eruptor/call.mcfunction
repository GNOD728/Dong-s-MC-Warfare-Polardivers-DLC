# 支援型 · R-36 爆裂铳（战备 ID = 5，序列 ↓ ← ↓ ↑ → ↓）
function djzc444_pd:stratagem/input/reset

execute unless score @s djzc444_pd.slot_r matches 5 unless score @s djzc444_pd.slot_g matches 5 unless score @s djzc444_pd.slot_b matches 5 unless score @s djzc444_pd.slot_4 matches 5 run return run function djzc444_pd:stratagem/api/reject_equip
execute if score @s djzc444_pd.cd_5 matches 1.. run return run function djzc444_pd:stratagem/api/reject_cd

clear @s *[minecraft:custom_data~{tags:["pd_wea_eruptor"]}]
clear @s *[minecraft:custom_data~{tags:["pd_ammo_eruptor"]}]

give @s minecraft:crossbow[minecraft:custom_name={text:"R-36 爆裂铳",color:"aqua",italic:false},minecraft:lore=[{text:"快速装填 I · 母弹 60 伤 + 12 枚直射破片",color:"gray",italic:false}],minecraft:enchantments={quick_charge:1},minecraft:unbreakable={},minecraft:custom_data={tags:["pd_wea_eruptor"]},charged_projectiles=[{id:"minecraft:firework_rocket",count:1,components:{"minecraft:fireworks":{flight_duration:1,explosions:[{shape:"small_ball",colors:[I;16755200,16776960]}]},"minecraft:custom_data":{tags:["pd_ammo_eruptor"]}}}]]
give @s minecraft:firework_rocket[minecraft:custom_name={text:"R-36 母弹",color:"aqua",italic:false},minecraft:lore=[{text:"爆裂铳专用 · 飞行时间 1",color:"gray",italic:false}],minecraft:fireworks={flight_duration:1,explosions:[{shape:"small_ball",colors:[I;16755200,16776960]}]},minecraft:custom_data={tags:["pd_ammo_eruptor"]}] 11

scoreboard players set @s djzc444_pd.cd_5 75

title @s actionbar {text:"✔ R-36 爆裂铳 已投放 · 12 发",color:"aqua"}
playsound minecraft:block.beacon.activate master @s ~ ~ ~ 0.7 0.9
function djzc444_pd:stratagem/hud/refresh
