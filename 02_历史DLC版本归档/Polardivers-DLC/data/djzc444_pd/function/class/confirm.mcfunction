scoreboard players reset @s djzc444_pd.ui
execute if entity @s[tag=!pd_pick_light,tag=!pd_pick_medium,tag=!pd_pick_heavy] run tellraw @s {text:"请先选择护甲，战备槽可以留空。",color:"gold"}
execute if entity @s[tag=!pd_pick_light,tag=!pd_pick_medium,tag=!pd_pick_heavy] run return run function djzc444_pd:dialog/loadout_menu
tag @s remove pd_editing
clear @s
tag @s remove GF
tag @s remove AF
tag @s remove bzb
tag @s remove fkb
tag @s remove ggne
tag @s remove jjs
tag @s remove jzb
tag @s remove ltjd
tag @s remove scj
tag @s remove yqb
tag @s add GF
tag @s add pd_diver
execute if entity @s[tag=pd_pick_light] run scoreboard players set @s djzc444_pd.armor 1
execute if entity @s[tag=pd_pick_medium] run scoreboard players set @s djzc444_pd.armor 2
execute if entity @s[tag=pd_pick_heavy] run scoreboard players set @s djzc444_pd.armor 3
execute if score @s djzc444_pd.armor matches 1 run function djzc444:type/armor/armor_light_helmet
execute if score @s djzc444_pd.armor matches 1 run function djzc444:type/armor/armor_default_chestplate
execute if score @s djzc444_pd.armor matches 1 run function djzc444:type/armor/armor_light_leggings
execute if score @s djzc444_pd.armor matches 1 run function djzc444:type/armor/armor_light_boots
execute if score @s djzc444_pd.armor matches 2 run function djzc444:type/armor/armor_default_helmet
execute if score @s djzc444_pd.armor matches 2 run function djzc444:type/armor/armor_default_chestplate
execute if score @s djzc444_pd.armor matches 2 run function djzc444:type/armor/armor_default_leggings
execute if score @s djzc444_pd.armor matches 2 run function djzc444:type/armor/armor_default_boots
execute if score @s djzc444_pd.armor matches 3 run function djzc444:type/armor/armor_heavy_helmet
execute if score @s djzc444_pd.armor matches 3 run function djzc444:type/armor/armor_heavy_chestplate
execute if score @s djzc444_pd.armor matches 3 run function djzc444:type/armor/armor_heavy_leggings
execute if score @s djzc444_pd.armor matches 3 run function djzc444:type/armor/armor_default_boots
function djzc444:game/lib_armor_sync
execute store success score @s djzc444_pd.slot_r if entity @s[tag=pd_pick_r]
execute store success score @s djzc444_pd.slot_g if entity @s[tag=pd_pick_g]
execute store success score @s djzc444_pd.slot_b if entity @s[tag=pd_pick_b]
tag @s remove pd_pick_light
tag @s remove pd_pick_medium
tag @s remove pd_pick_heavy
tag @s remove pd_pick_r
tag @s remove pd_pick_g
tag @s remove pd_pick_b
scoreboard players set @s djzc444_pd.cd_r 0
scoreboard players set @s djzc444_pd.cd_g 0
scoreboard players set @s djzc444_pd.cd_b 0
scoreboard players set @s djzc444_pd.lib_cd 0
scoreboard players set @s djzc444_pd.rclick 0
scoreboard players set @s djzc444_pd.death 0
scoreboard players set @s djzc444_pd.seq_len 0
scoreboard players set @s djzc444_pd.seq_code 0
scoreboard players set @s djzc444_pd.in_lock 0
scoreboard players set @s djzc444_pd.drop_invul 0
scoreboard players set @s djzc444_pd.uses_r 2
tag @s remove pd_dropping
function djzc444_pd:weapon/give_liberator
function djzc444_pd:weapon/give_stim
give @s minecraft:bread 32
function djzc444_pd:weapon/give_caller
function djzc444:weapon/books_all
tellraw @s {text:"▌ 极地潜兵已整备，请选择传送点。",color:"gold"}
