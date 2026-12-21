# 防御型 · A/FLAM-40 火焰哨戒炮（战备 ID = 17，序列 ↓ ↑ → ↓）
# 冷却 100 秒；200 HP，18m 近距火柱喷射，被摧毁后爆炸造成 45 点爆炸伤害。
function djzc444_pd:stratagem/input/reset

execute unless score @s djzc444_pd.slot_r matches 17 unless score @s djzc444_pd.slot_g matches 17 unless score @s djzc444_pd.slot_b matches 17 unless score @s djzc444_pd.slot_4 matches 17 run return run function djzc444_pd:stratagem/api/reject_equip
execute if score @s djzc444_pd.cd_17 matches 1.. run return run function djzc444_pd:stratagem/api/reject_cd

give @s minecraft:snowball[minecraft:item_model="minecraft:emerald",minecraft:custom_name={text:"火焰哨戒炮",color:"green",italic:false},minecraft:lore=[{text:"右键远投 · 1.5s部署 200HP 火焰哨戒炮 (18m火柱 · 摧毁45伤爆炸 · 100sCD)",color:"gray",italic:false}],minecraft:custom_data={tags:["pd_ball_flame_sentry"]}] 1
execute unless score debug djzc.option matches 1 run scoreboard players set @s djzc444_pd.cd_17 100

title @s actionbar {text:"✔ 已呼叫 火焰哨戒炮",color:"green"}
playsound minecraft:block.beacon.activate master @s ~ ~ ~ 0.8 1.25
function djzc444_pd:stratagem/hud/refresh
