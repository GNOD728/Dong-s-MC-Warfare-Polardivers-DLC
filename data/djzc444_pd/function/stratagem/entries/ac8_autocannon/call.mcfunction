# 支援型 · AC-8 机炮（战备 ID = 9，序列 ↓ ← ↓ ↑ ↑ →）
# 弹药 10+60 发，左键切换 穿甲高爆/高射空爆，右键开火，按住 Shift 蹲下定身换弹（半仓 2.5s / 空仓 5.0s）。
function djzc444_pd:stratagem/input/reset

execute unless score @s djzc444_pd.slot_r matches 9 unless score @s djzc444_pd.slot_g matches 9 unless score @s djzc444_pd.slot_b matches 9 unless score @s djzc444_pd.slot_4 matches 9 run return run function djzc444_pd:stratagem/api/reject_equip
execute if score @s djzc444_pd.cd_9 matches 1.. run return run function djzc444_pd:stratagem/api/reject_cd

clear @s minecraft:warped_fungus_on_a_stick[minecraft:custom_data={tags:["pd_autocannon"]}]
give @s minecraft:warped_fungus_on_a_stick[minecraft:item_model="minecraft:crossbow",minecraft:custom_name=[{text:"AC-8 ",color:"aqua",italic:false},{text:"机炮",color:"white",italic:false}],minecraft:lore=[{text:"右键开火 (2.5发/s · 后坐力) · 左键切换 穿甲高爆/高射空爆",color:"gray",italic:false},{text:"按住 Shift 蹲下定身装填桥夹 (+5发/1.2s · 10+60发)",color:"yellow",italic:false}],minecraft:enchantments={"djzc444:recoil":1},minecraft:custom_data={tags:["pd_autocannon"]},minecraft:unbreakable={}] 1

scoreboard players set @s djzc444_pd.ac_mag 10
scoreboard players set @s djzc444_pd.ac_res 60
scoreboard players set @s djzc444_pd.ac_cd 0
scoreboard players set @s djzc444_pd.ac_mode 0
scoreboard players set @s djzc444_pd.ac_rld 0
scoreboard players set @s djzc444_pd.ac_rld_max 0
tag @s remove pd_ac_reloading
execute unless score debug djzc.option matches 1 run scoreboard players set @s djzc444_pd.cd_9 120

title @s actionbar [{text:"✔ 已呼叫 ",color:"aqua"},{text:"AC-8 机炮 ",color:"white",bold:true},{text:"[穿甲高爆] 10+60 · 左键切模式 / Shift蹲下换弹",color:"yellow"}]
playsound minecraft:block.beacon.activate master @s ~ ~ ~ 0.8 1.25
function djzc444_pd:stratagem/hud/refresh
