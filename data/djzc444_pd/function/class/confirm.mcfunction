scoreboard players reset @s djzc444_pd.ui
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
execute if entity @s[tag=!pd_pick_light,tag=!pd_pick_medium,tag=!pd_pick_heavy] run scoreboard players set @s djzc444_pd.armor 2
execute if entity @s[tag=pd_pick_light] run scoreboard players set @s djzc444_pd.armor 1
execute if entity @s[tag=pd_pick_medium] run scoreboard players set @s djzc444_pd.armor 2
execute if entity @s[tag=pd_pick_heavy] run scoreboard players set @s djzc444_pd.armor 3
function djzc444_pd:class/armor
function djzc444:game/lib_armor_sync

# 写入 4 个自由战备槽与武器槽
scoreboard players operation @s djzc444_pd.slot_r = @s djzc444_pd.pick_r
scoreboard players operation @s djzc444_pd.slot_g = @s djzc444_pd.pick_g
scoreboard players operation @s djzc444_pd.slot_b = @s djzc444_pd.pick_b
scoreboard players operation @s djzc444_pd.slot_4 = @s djzc444_pd.pick_4
scoreboard players operation @s djzc444_pd.primary = @s djzc444_pd.pick_primary
scoreboard players operation @s djzc444_pd.secondary = @s djzc444_pd.pick_secondary
scoreboard players operation @s djzc444_pd.grenade = @s djzc444_pd.pick_grenade

tag @s remove pd_pick_light
tag @s remove pd_pick_medium
tag @s remove pd_pick_heavy

function djzc444_pd:advancement/sync_prev
tag @s add pd_tmp_allred
execute if score @s djzc444_pd.slot_r matches 0 run tag @s remove pd_tmp_allred
execute if score @s djzc444_pd.slot_r matches 3..6 run tag @s remove pd_tmp_allred
execute if score @s djzc444_pd.slot_r matches 8..14 run tag @s remove pd_tmp_allred
execute if score @s djzc444_pd.slot_r matches 17.. run tag @s remove pd_tmp_allred
execute if score @s djzc444_pd.slot_g matches 0 run tag @s remove pd_tmp_allred
execute if score @s djzc444_pd.slot_g matches 3..6 run tag @s remove pd_tmp_allred
execute if score @s djzc444_pd.slot_g matches 8..14 run tag @s remove pd_tmp_allred
execute if score @s djzc444_pd.slot_g matches 17.. run tag @s remove pd_tmp_allred
execute if score @s djzc444_pd.slot_b matches 0 run tag @s remove pd_tmp_allred
execute if score @s djzc444_pd.slot_b matches 3..6 run tag @s remove pd_tmp_allred
execute if score @s djzc444_pd.slot_b matches 8..14 run tag @s remove pd_tmp_allred
execute if score @s djzc444_pd.slot_b matches 17.. run tag @s remove pd_tmp_allred
execute if score @s djzc444_pd.slot_4 matches 0 run tag @s remove pd_tmp_allred
execute if score @s djzc444_pd.slot_4 matches 3..6 run tag @s remove pd_tmp_allred
execute if score @s djzc444_pd.slot_4 matches 8..14 run tag @s remove pd_tmp_allred
execute if score @s djzc444_pd.slot_4 matches 17.. run tag @s remove pd_tmp_allred
execute if entity @s[tag=pd_tmp_allred] run advancement grant @s only djzc444_pd:polardivers/all_red
tag @s remove pd_tmp_allred
# 首次初始化 6 件战备的独立冷却与充能次数（后续死亡/重选兵种继承冷却）
scoreboard players add @s djzc444_pd.cd_1 0
scoreboard players add @s djzc444_pd.cd_2 0
scoreboard players add @s djzc444_pd.cd_3 0
scoreboard players add @s djzc444_pd.cd_4 0
scoreboard players add @s djzc444_pd.cd_5 0
scoreboard players add @s djzc444_pd.cd_6 0
scoreboard players add @s djzc444_pd.cd_7 0
scoreboard players add @s djzc444_pd.cd_8 0
scoreboard players add @s djzc444_pd.cd_9 0
scoreboard players add @s djzc444_pd.cd_10 0
scoreboard players add @s djzc444_pd.cd_11 0
scoreboard players add @s djzc444_pd.cd_12 0
scoreboard players add @s djzc444_pd.cd_13 0
scoreboard players add @s djzc444_pd.cd_14 0
scoreboard players add @s djzc444_pd.cd_15 0
scoreboard players add @s djzc444_pd.cd_16 0
scoreboard players add @s djzc444_pd.cd_17 0
execute unless score @s djzc444_pd.u_1 matches 0.. run scoreboard players set @s djzc444_pd.u_1 2
execute unless score @s djzc444_pd.u_2 matches 0.. run scoreboard players set @s djzc444_pd.u_2 3
execute unless score @s djzc444_pd.u_8 matches 0.. run scoreboard players set @s djzc444_pd.u_8 3
execute unless score @s djzc444_pd.u_12 matches 0.. run scoreboard players set @s djzc444_pd.u_12 2
execute unless score @s djzc444_pd.u_16 matches 0.. run scoreboard players set @s djzc444_pd.u_16 5

scoreboard players set @s djzc444_pd.lib_cd 0
scoreboard players set @s djzc444_pd.amr_ammo 0
scoreboard players set @s djzc444_pd.amr_cd 0
scoreboard players set @s djzc444_pd.ac_mag 0
scoreboard players set @s djzc444_pd.ac_res 0
scoreboard players set @s djzc444_pd.ac_cd 0
scoreboard players set @s djzc444_pd.ac_mode 0
scoreboard players set @s djzc444_pd.ac_rld 0
scoreboard players set @s djzc444_pd.rclick 0
scoreboard players set @s djzc444_pd.death 0
scoreboard players set @s djzc444_pd.seq_len 0
scoreboard players set @s djzc444_pd.seq_code 0
scoreboard players set @s djzc444_pd.in_lock 0
scoreboard players set @s djzc444_pd.drop_invul 0
attribute @s minecraft:fall_damage_multiplier base set 1.0
tag @s remove pd_dropping
tag @s remove pd_amr_scope
execute if score @s djzc444_pd.primary matches 1 run function djzc444_pd:weapon/give_liberator
execute if score @s djzc444_pd.primary matches 2 run function djzc444_pd:weapon/give_eruptor
execute if score @s djzc444_pd.primary matches 3 run function djzc444_pd:weapon/give_scorcher
execute if score @s djzc444_pd.primary matches 4 run function djzc444_pd:weapon/give_scythe
execute if score @s djzc444_pd.secondary matches 1 run function djzc444_pd:weapon/give_ultimatum
execute if score @s djzc444_pd.secondary matches 2 run function djzc444_pd:weapon/give_peacemaker
execute if score @s djzc444_pd.secondary matches 3 run function djzc444_pd:weapon/give_dagger
execute if score @s djzc444_pd.grenade matches 1 run function djzc444_pd:weapon/give_g12
execute if score @s djzc444_pd.grenade matches 2 run function djzc444_pd:weapon/give_g4
function djzc444_pd:weapon/give_stim
give @s minecraft:golden_carrot 32
function djzc444_pd:weapon/give_caller
function djzc444:weapon/books_all
# 触发冬战 1.0.7.2-1226/1229 官方切兵种钩子（兼容「人手一把191」开关与卧姿/弹头安全清理）
function #djzc999:on_class_change
function djzc444_pd:stratagem/hud/ensure
function djzc444_pd:stratagem/hud/refresh
tellraw @s {text:"▌ 极地潜兵已整备，请选择传送点。",color:"gold"}
