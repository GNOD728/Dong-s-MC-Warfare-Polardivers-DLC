# 防御型 · A/MG-43 哨戒机枪
# 序列：↓ ↑ → → ↑
function djzc444_pd:stratagem/input/reset

execute unless score @s djzc444_pd.slot_g matches 1 run return run function djzc444_pd:stratagem/api/reject_equip
execute if score @s djzc444_pd.cd_g matches 1.. run return run function djzc444_pd:stratagem/api/reject_cd

give @s minecraft:snowball[minecraft:item_model="minecraft:emerald",minecraft:custom_name={text:"A/MG-43 哨戒机枪",color:"green",italic:false},minecraft:lore=[{text:"右键投掷 · 落地部署",color:"gray",italic:false}],minecraft:custom_data={tags:["pd_snowball_sentry"]}] 1
scoreboard players set @s djzc444_pd.cd_g 90

title @s actionbar {text:"✔ 已呼叫 A/MG-43 哨戒机枪",color:"green"}
playsound minecraft:block.beacon.activate master @s ~ ~ ~ 0.7 1.1
function djzc444_pd:stratagem/hud/refresh
