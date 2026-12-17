# Shift + 右键：瞬间切换 穿甲高爆 (APHET) ↔ 高射空爆 (FLAK)
execute if score @s djzc444_pd.ac_mode matches 0 run scoreboard players set @s djzc444_pd.ac_mode 2
execute if score @s djzc444_pd.ac_mode matches 1 run scoreboard players set @s djzc444_pd.ac_mode 0
execute if score @s djzc444_pd.ac_mode matches 2 run scoreboard players set @s djzc444_pd.ac_mode 1

playsound minecraft:block.lever.click player @s ~ ~ ~ 0.9 1.35
function djzc444_pd:stratagem/entries/ac8_autocannon/hud_ammo
