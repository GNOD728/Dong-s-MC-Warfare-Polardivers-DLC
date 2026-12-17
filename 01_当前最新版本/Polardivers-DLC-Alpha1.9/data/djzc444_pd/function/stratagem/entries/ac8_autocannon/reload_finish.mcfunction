# 完成 1 轮桥夹换弹：每次最多装入 5 发（且不超过弹夹上限 10 发与当前备弹 ac_res）；若仍不满 10 发且继续按住 Shift，下一 tick 自动衔接第二轮 5 发桥夹。
scoreboard players set #need djzc444_pd.calc 10
scoreboard players operation #need djzc444_pd.calc -= @s djzc444_pd.ac_mag
execute if score #need djzc444_pd.calc matches 6.. run scoreboard players set #need djzc444_pd.calc 5

scoreboard players operation #load djzc444_pd.calc = #need djzc444_pd.calc
execute if score @s djzc444_pd.ac_res < #load djzc444_pd.calc run scoreboard players operation #load djzc444_pd.calc = @s djzc444_pd.ac_res

scoreboard players operation @s djzc444_pd.ac_mag += #load djzc444_pd.calc
scoreboard players operation @s djzc444_pd.ac_res -= #load djzc444_pd.calc

scoreboard players set @s djzc444_pd.ac_rld 0
tag @s remove pd_ac_reloading
attribute @s minecraft:jump_strength base set 0.42
playsound minecraft:block.piston.contract player @s ~ ~ ~ 0.8 1.5
playsound minecraft:entity.experience_orb.pickup player @s ~ ~ ~ 0.5 1.5
function djzc444_pd:stratagem/entries/ac8_autocannon/hud_ammo
