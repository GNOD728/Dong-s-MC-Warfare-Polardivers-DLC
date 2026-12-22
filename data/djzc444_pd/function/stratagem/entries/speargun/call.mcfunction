# 支援型 · 矛枪（战备 ID = 11，序列 ↓ → ↓ ← ↑ →）
# 快速装填 III 弩 + 12 发专属毒矛箭矢；箭矢落点（命中实体或插地）爆发 6 秒半径 4.5 格高浓毒雾气。
function djzc444_pd:stratagem/input/reset

execute unless score @s djzc444_pd.slot_r matches 11 unless score @s djzc444_pd.slot_g matches 11 unless score @s djzc444_pd.slot_b matches 11 unless score @s djzc444_pd.slot_4 matches 11 run return run function djzc444_pd:stratagem/api/reject_equip
execute if score @s djzc444_pd.cd_11 matches 1.. run return run function djzc444_pd:stratagem/api/reject_cd

clear @s *[minecraft:custom_data~{tags:["pd_wea_speargun"]}]
clear @s *[minecraft:custom_data~{tags:["pd_ammo_spear"]}]

give @s minecraft:crossbow[minecraft:custom_name={text:"矛枪",color:"aqua",italic:false},minecraft:lore=[{text:"快速装填 III · 直击35(重甲50)穿盾+1.5s缓慢IV · 落点爆发6s毒雾气",color:"gray",italic:false}],minecraft:enchantments={"minecraft:quick_charge":3,"djzc444:recoil":1},minecraft:unbreakable={},minecraft:custom_data={tags:["pd_wea_speargun"]},charged_projectiles=[{id:"minecraft:arrow",count:1,components:{"minecraft:custom_name":{text:"毒矛箭矢",color:"green",italic:false},"minecraft:custom_data":{tags:["pd_ammo_spear"]}}}]]
give @s minecraft:arrow[minecraft:custom_name={text:"毒矛箭矢",color:"green",italic:false},minecraft:lore=[{text:"矛枪专用 · 落点爆发半径4.5格浓毒雾",color:"gray",italic:false}],minecraft:custom_data={tags:["pd_ammo_spear"]}] 11

execute unless score debug djzc.option matches 1 run scoreboard players set @s djzc444_pd.cd_11 90

title @s actionbar {text:"✔ 矛枪 已投放 · 12 发 (快速装填 III)",color:"aqua"}
playsound minecraft:block.beacon.activate master @s ~ ~ ~ 0.7 1.15
function djzc444_pd:stratagem/hud/refresh
