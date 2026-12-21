# 进攻型 · 飞鹰扫射（战备 ID = 16，序列 ↑ → →）
# 5 发充能，全部用尽后进入 30 秒飞鹰整备冷却；0.8s 超短前摇直线扫射（25伤 / 重甲+10）。
function djzc444_pd:stratagem/input/reset

execute unless score @s djzc444_pd.slot_r matches 16 unless score @s djzc444_pd.slot_g matches 16 unless score @s djzc444_pd.slot_b matches 16 unless score @s djzc444_pd.slot_4 matches 16 run return run function djzc444_pd:stratagem/api/reject_equip
execute if score @s djzc444_pd.cd_16 matches 1.. run return run function djzc444_pd:stratagem/api/reject_cd
execute unless score @s djzc444_pd.u_16 matches 1.. run return run function djzc444_pd:stratagem/api/reject_cd

give @s minecraft:snowball[minecraft:item_model="minecraft:redstone",minecraft:custom_name={text:"飞鹰扫射",color:"red",italic:false},minecraft:lore=[{text:"右键远投 · 0.8s后沿投掷朝向直线扫射26格 (25伤/重甲+10 · 5发/30sCD)",color:"gray",italic:false}],minecraft:custom_data={tags:["pd_ball_strafing"]}] 1
execute unless score debug djzc.option matches 1 run scoreboard players remove @s djzc444_pd.u_16 1
execute unless score debug djzc.option matches 1 if score @s djzc444_pd.u_16 matches ..0 run scoreboard players set @s djzc444_pd.cd_16 30

title @s actionbar {text:"✔ 已呼叫 飞鹰扫射",color:"red"}
playsound minecraft:block.beacon.activate master @s ~ ~ ~ 0.8 1.35
function djzc444_pd:stratagem/hud/refresh
