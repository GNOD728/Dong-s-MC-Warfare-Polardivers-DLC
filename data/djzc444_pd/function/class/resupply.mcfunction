# 极地潜兵死亡后按当前整备补给（GP-20 最后通牒每次阵亡仅补给 1 发备弹）
execute if score @s djzc444_pd.primary matches 1 run scoreboard players set @s djzc444_pd.lib_ammo 45
execute if score @s djzc444_pd.primary matches 1 run scoreboard players set @s djzc444_pd.lib_mags 8
execute if score @s djzc444_pd.primary matches 1 run scoreboard players set @s djzc444_pd.lib_rld 0
execute if score @s djzc444_pd.primary matches 1 run scoreboard players set @s djzc444_pd.lib_rpm 0
execute if score @s djzc444_pd.primary matches 1 run scoreboard players set @s djzc444_pd.lib_hold 0
execute if score @s djzc444_pd.primary matches 1 run tag @s remove pd_lib_reloading
execute if score @s djzc444_pd.primary matches 1 run scoreboard players set @s djzc444_pd.lib_cd 0
execute if score @s djzc444_pd.primary matches 1 run scoreboard players set @s djzc444_pd.lib_burst -1
execute if score @s djzc444_pd.primary matches 1 unless items entity @s container.* *[minecraft:custom_data~{tags:["pd_liberator"]}] unless items entity @s weapon.offhand *[minecraft:custom_data~{tags:["pd_liberator"]}] run function djzc444_pd:weapon/give_liberator

execute if score @s djzc444_pd.primary matches 2 run function djzc444_pd:weapon/give_eruptor
execute if score @s djzc444_pd.primary matches 3 run scoreboard players set @s djzc444_pd.scorch_mag 20
execute if score @s djzc444_pd.primary matches 3 run scoreboard players set @s djzc444_pd.scorch_res 100
execute if score @s djzc444_pd.primary matches 3 run scoreboard players set @s djzc444_pd.scorch_rld 0
execute if score @s djzc444_pd.primary matches 3 unless items entity @s container.* *[minecraft:custom_data~{tags:["pd_scorcher"]}] unless items entity @s weapon.offhand *[minecraft:custom_data~{tags:["pd_scorcher"]}] run function djzc444_pd:weapon/give_scorcher

execute if score @s djzc444_pd.primary matches 4 run scoreboard players set @s djzc444_pd.scythe_heat 0
execute if score @s djzc444_pd.primary matches 4 run scoreboard players set @s djzc444_pd.scythe_sinks 4
execute if score @s djzc444_pd.primary matches 4 run scoreboard players set @s djzc444_pd.scythe_rld 0
execute if score @s djzc444_pd.primary matches 4 unless items entity @s container.* *[minecraft:custom_data~{tags:["pd_scythe"]}] unless items entity @s weapon.offhand *[minecraft:custom_data~{tags:["pd_scythe"]}] run function djzc444_pd:weapon/give_scythe

# GP-20 最后通牒：每次阵亡仅补给 1 发备弹（上限 1+1）
execute if score @s djzc444_pd.secondary matches 1 unless items entity @s container.* *[minecraft:custom_data~{tags:["pd_ultimatum"]}] unless items entity @s weapon.offhand *[minecraft:custom_data~{tags:["pd_ultimatum"]}] run give @s minecraft:warped_fungus_on_a_stick[minecraft:item_model="minecraft:netherite_shovel",minecraft:custom_name=[{text:"GP-20 ",color:"red",italic:false},{text:"最后通牒",color:"gold",italic:false}],minecraft:lore=[{text:"右键发射重型榴弹 (初速20m/s · 抛物线下坠 · 1+1备弹)",color:"gray",italic:false},{text:"250直击(速度越高伤害越高) + 500爆炸 (+重甲500) · 阵亡仅补1发",color:"yellow",italic:false}],minecraft:custom_data={tags:["pd_ultimatum"]},minecraft:unbreakable={}]
scoreboard players set #ult_gave djzc444_pd.calc 0
execute if score @s djzc444_pd.secondary matches 1 if score @s djzc444_pd.ult_mag matches 0 run scoreboard players set #ult_gave djzc444_pd.calc 1
execute if score @s djzc444_pd.secondary matches 1 if score #ult_gave djzc444_pd.calc matches 1 run scoreboard players set @s djzc444_pd.ult_mag 1
execute if score @s djzc444_pd.secondary matches 1 if score #ult_gave djzc444_pd.calc matches 0 if score @s djzc444_pd.ult_mag matches 1 if score @s djzc444_pd.ult_res matches 0 run scoreboard players set @s djzc444_pd.ult_res 1

execute if score @s djzc444_pd.secondary matches 2 run scoreboard players set @s djzc444_pd.peace_mag 15
execute if score @s djzc444_pd.secondary matches 2 run scoreboard players set @s djzc444_pd.peace_res 120
execute if score @s djzc444_pd.secondary matches 2 run scoreboard players set @s djzc444_pd.peace_rld 0
execute if score @s djzc444_pd.secondary matches 2 unless items entity @s container.* *[minecraft:custom_data~{tags:["pd_peacemaker"]}] unless items entity @s weapon.offhand *[minecraft:custom_data~{tags:["pd_peacemaker"]}] run function djzc444_pd:weapon/give_peacemaker

execute if score @s djzc444_pd.secondary matches 3 run scoreboard players set @s djzc444_pd.dag_heat 0
execute if score @s djzc444_pd.secondary matches 3 run scoreboard players set @s djzc444_pd.dag_sinks 4
execute if score @s djzc444_pd.secondary matches 3 run scoreboard players set @s djzc444_pd.dag_rld 0
execute if score @s djzc444_pd.secondary matches 3 unless items entity @s container.* *[minecraft:custom_data~{tags:["pd_dagger"]}] unless items entity @s weapon.offhand *[minecraft:custom_data~{tags:["pd_dagger"]}] run function djzc444_pd:weapon/give_dagger

execute if score @s djzc444_pd.grenade matches 1 run function djzc444_pd:weapon/give_g12
execute if score @s djzc444_pd.grenade matches 2 run function djzc444_pd:weapon/give_g4

clear @s *[minecraft:custom_data~{tags:["pd_stim"]}]
function djzc444_pd:weapon/give_stim

clear @s minecraft:golden_carrot
give @s minecraft:golden_carrot 32
tellraw @s [{text:"▌ 极地潜兵  ",color:"gold"},{text:"已按整备完成复活补给（GP-20 最后通牒仅补 1 发备弹）。",color:"yellow"}]
