execute unless data storage djzc:api addon_registered.djzc444_pd run function djzc444_pd:api/register
scoreboard players reset @a[scores={djzc444_pd.dlc=1}] djzc444_pd.dlc
scoreboard players reset @a[scores={djzc444_pd.dlc=2}] djzc444_pd.dlc
execute as @a[scores={djzc444_pd.dlc=3}] run function djzc444_pd:dlc/menu
execute as @a[scores={djzc444_pd.dlc=4}] run function djzc444_pd:dlc/mute
execute as @a[scores={djzc444_pd.dlc=5}] run function djzc444_pd:dlc/unmute
execute as @a[scores={djzc444_pd.dlc=6}] run function djzc444_pd:dummy/menu
execute as @a[scores={djzc444_pd.dlc=7}] at @s run function djzc444_pd:dummy/spawn_none
execute as @a[scores={djzc444_pd.dlc=8}] at @s run function djzc444_pd:dummy/spawn_iron
execute as @a[scores={djzc444_pd.dlc=9}] at @s run function djzc444_pd:dummy/spawn_netherite
execute as @a[scores={djzc444_pd.dlc=10}] at @s run function djzc444_pd:dummy/spawn_iron20
execute as @a[scores={djzc444_pd.dlc=11}] run function djzc444_pd:dummy/heal_all
scoreboard players reset @a[scores={djzc444_pd.dlc=12}] djzc444_pd.dlc
execute as @a[scores={djzc444_pd.dlc=13}] at @s run function djzc444_pd:dummy/spawn_trio
execute as @a[scores={djzc444_pd.dlc=14}] at @s run function djzc444_pd:dummy/spawn_light
scoreboard players reset @a[scores={djzc444_pd.dlc=15}] djzc444_pd.dlc
scoreboard players reset @a[scores={djzc444_pd.dlc=16}] djzc444_pd.dlc
scoreboard players reset @a[scores={djzc444_pd.dlc=17}] djzc444_pd.dlc
execute as @a[scores={djzc444_pd.dlc=18}] run function djzc444_pd:admin/op_panel
execute as @a[scores={djzc444_pd.dlc=20}] run function djzc444_pd:admin/debug_gear
execute as @a[scores={djzc444_pd.dlc=21..38}] run function djzc444_pd:admin/give_debug_gear
scoreboard players reset @a[scores={djzc444_pd.dlc=..-1}] djzc444_pd.dlc
scoreboard players reset @a[scores={djzc444_pd.dlc=19}] djzc444_pd.dlc
scoreboard players reset @a[scores={djzc444_pd.dlc=39..}] djzc444_pd.dlc
scoreboard players enable @a djzc444_pd.dlc
execute as @e[type=husk,tag=pd_dummy_init] at @s run function djzc444_pd:dummy/init_spawned
execute as @e[type=husk,tag=pd_dummy,tag=!pd_dummy_init] at @s run function djzc444_pd:dummy/tick
function djzc444_pd:pve/tick
# 1226 宿主会因其他玩家在地表而跳过所有人的请求。只处理未被消费的原版编号。
execute as @a[scores={djzc.type_choose=1..8}] at @s run function djzc444_pd:pve/choose
execute as @a[scores={djzc.tp=1..20}] at @s run function djzc444_pd:pve/travel
execute unless score #enabled djzc444_pd.dlc matches 1 run return 0
execute unless score debug djzc.option matches 1 as @a[scores={djzc.type_choose=9},predicate=!djzc444:height_under40] at @s run function djzc444_pd:pve/deny_choose
execute unless score debug djzc.option matches 1 as @a[scores={djzc.tp=21},predicate=!djzc444:height_under40] at @s run function djzc444_pd:pve/deny_travel
execute if score debug djzc.option matches 0 as @a[predicate=djzc444:height_under40,scores={djzc.type_choose=9}] at @s run function djzc444_pd:class/open_loadout
execute if score debug djzc.option matches 1 as @a[scores={djzc.type_choose=9}] at @s run function djzc444_pd:class/open_loadout
execute as @a[tag=pd_editing,scores={djzc.tp=1..}] run tag @s remove pd_editing
execute unless score #enabled djzc444_pd.pve matches 1 as @a[tag=pd_editing,tag=pd_diver,predicate=djzc444_pd:holding_caller] run tag @s remove pd_editing
execute if score #enabled djzc444_pd.pve matches 1 unless score debug djzc.option matches 1 as @a[tag=pd_editing,predicate=!djzc444:height_under40] run tag @s remove pd_editing
execute if score debug djzc.option matches 0 as @a[tag=pd_diver,predicate=djzc444:height_under40,scores={djzc.tp=21}] at @s run function djzc444_pd:drop/random_drop
execute if score debug djzc.option matches 1 as @a[tag=pd_diver,scores={djzc.tp=21}] at @s run function djzc444_pd:drop/random_drop
execute as @a[tag=!pd_diver,scores={djzc.tp=21}] run tellraw @s [{text:"▌ 极地潜兵 ",color:"gold",bold:true},{text:"仅极地潜兵可使用轨道空降舱！",color:"red"}]
scoreboard players reset @a[tag=!pd_diver,scores={djzc.tp=21}] djzc.tp
execute as @a unless score @s djzc444_pd.uid matches 1.. run function djzc444_pd:class/uid
execute as @a[tag=pd_diver] run function djzc444_pd:class/check_role
execute as @a[tag=pd_diver,tag=!GF] run function djzc444_pd:class/leave
execute as @a[scores={djzc444_pd.death=1..}] run function djzc444_pd:class/death
execute as @a[scores={djzc444_pd.ui=..-1}] run scoreboard players reset @s djzc444_pd.ui
execute as @a[scores={djzc444_pd.ui=1..}] at @s run function djzc444_pd:class/select
scoreboard players enable @a djzc444_pd.ui

# --- AR-23 解放者 & APW-1 反器材步枪 & AC-8 机炮（非潜兵单位拿到同样可使用）---
scoreboard players remove @a[scores={djzc444_pd.lib_cd=1..}] djzc444_pd.lib_cd 1
scoreboard players remove @a[scores={djzc444_pd.lib_burst=1..}] djzc444_pd.lib_burst 1
scoreboard players add @a djzc444_pd.dive_cd 0
scoreboard players remove @a[scores={djzc444_pd.dive_cd=1..}] djzc444_pd.dive_cd 1
scoreboard players add @a djzc444_pd.recoil_guard 0
scoreboard players remove @a[scores={djzc444_pd.recoil_guard=1..}] djzc444_pd.recoil_guard 1
scoreboard players remove @a[scores={djzc444_pd.amr_cd=1..}] djzc444_pd.amr_cd 1
scoreboard players remove @a[scores={djzc444_pd.ac_cd=1..}] djzc444_pd.ac_cd 1
scoreboard players remove @a[scores={djzc444_pd.scorch_cd=1..}] djzc444_pd.scorch_cd 1
scoreboard players remove @a[scores={djzc444_pd.ult_cd=1..}] djzc444_pd.ult_cd 1
scoreboard players remove @a[scores={djzc444_pd.peace_cd=1..}] djzc444_pd.peace_cd 1
scoreboard players remove @a[scores={djzc444_pd.peace_burst=1..}] djzc444_pd.peace_burst 1
# 所有一号位主武器统一保留左键飞扑功能（解放者/爆裂铳/焦土/长柄镰；recoil_guard 防止后坐力误触，unless input_jump 防止疾跑跳误刷飞扑）
execute as @a[gamemode=!spectator,scores={djzc444_pd.dive_cd=0,djzc444_pd.recoil_guard=0},tag=!pd_dive_locked,predicate=djzc444_pd:holding_liberator_mainhand,predicate=djzc444_pd:lunge_speed,predicate=!djzc444_pd:input_jump] at @s run function djzc444_pd:weapon/liberator_dive
execute as @a[gamemode=!spectator,scores={djzc444_pd.dive_cd=0,djzc444_pd.recoil_guard=0},tag=!pd_dive_locked,predicate=djzc444_pd:holding_eruptor_mainhand,predicate=djzc444_pd:lunge_speed,predicate=!djzc444_pd:input_jump] at @s run function djzc444_pd:weapon/liberator_dive
execute as @a[gamemode=!spectator,scores={djzc444_pd.dive_cd=0,djzc444_pd.recoil_guard=0},tag=!pd_dive_locked,predicate=djzc444_pd:holding_scorcher_mainhand,predicate=djzc444_pd:lunge_speed,predicate=!djzc444_pd:input_jump] at @s run function djzc444_pd:weapon/liberator_dive
execute as @a[gamemode=!spectator,scores={djzc444_pd.dive_cd=0,djzc444_pd.recoil_guard=0},tag=!pd_dive_locked,predicate=djzc444_pd:holding_scythe_mainhand,predicate=djzc444_pd:lunge_speed,predicate=!djzc444_pd:input_jump] at @s run function djzc444_pd:weapon/liberator_dive
execute as @a[gamemode=!spectator,scores={djzc444_pd.dive_cd=0},tag=pd_dive_locked,predicate=djzc444_pd:holding_liberator_mainhand] at @s run function djzc444_pd:weapon/liberator_dive_ready
execute as @a[gamemode=!spectator,scores={djzc444_pd.dive_cd=0},tag=pd_dive_locked,predicate=djzc444_pd:holding_eruptor_mainhand] at @s run function djzc444_pd:weapon/liberator_dive_ready
execute as @a[gamemode=!spectator,scores={djzc444_pd.dive_cd=0},tag=pd_dive_locked,predicate=djzc444_pd:holding_scorcher_mainhand] at @s run function djzc444_pd:weapon/liberator_dive_ready
execute as @a[gamemode=!spectator,scores={djzc444_pd.dive_cd=0},tag=pd_dive_locked,predicate=djzc444_pd:holding_scythe_mainhand] at @s run function djzc444_pd:weapon/liberator_dive_ready
execute as @a[gamemode=!spectator,scores={djzc444_pd.rclick=1..},predicate=djzc444_pd:holding_liberator] if score @s djzc444_pd.lib_hold matches 0 run scoreboard players set @s djzc444_pd.lib_rpm 500
execute as @a[gamemode=!spectator,scores={djzc444_pd.rclick=1..},predicate=djzc444_pd:holding_liberator] run scoreboard players set @s djzc444_pd.lib_hold 6
execute as @a[gamemode=!spectator] at @s run function djzc444_pd:weapon/liberator_tick
execute as @a[gamemode=!spectator,scores={djzc444_pd.rclick=1..,djzc444_pd.amr_ammo=0},predicate=djzc444_pd:holding_amr] at @s run playsound minecraft:block.dispenser.fail player @s ~ ~ ~ 1 0.8
execute as @a[gamemode=!spectator,scores={djzc444_pd.rclick=1..,djzc444_pd.amr_ammo=0},predicate=djzc444_pd:holding_amr] at @s run title @s actionbar {text:"APW-1 反器材步枪 弹药耗尽 (0/25)",color:"red"}
execute as @a[gamemode=!spectator,scores={djzc444_pd.rclick=1..,djzc444_pd.amr_ammo=1..,djzc444_pd.amr_cd=0},predicate=djzc444_pd:holding_amr] at @s run function djzc444_pd:stratagem/entries/apw1_amr/fire
execute as @a[gamemode=!spectator,scores={djzc444_pd.rclick=1..},predicate=djzc444_pd:holding_ac] at @s run function djzc444_pd:stratagem/entries/ac8_autocannon/fire
execute as @a[gamemode=!spectator,scores={djzc444_pd.rclick=1..},predicate=djzc444_pd:holding_scorcher_mainhand] run scoreboard players set @s djzc444_pd.scorch_hold 6
execute as @a[gamemode=!spectator,scores={djzc444_pd.rclick=1..},predicate=djzc444_pd:holding_scythe_mainhand] run scoreboard players set @s djzc444_pd.scythe_hold 6
execute as @a[gamemode=!spectator,scores={djzc444_pd.rclick=1..,djzc444_pd.ult_cd=0},predicate=djzc444_pd:holding_ultimatum] at @s run function djzc444_pd:weapon/ultimatum_fire
execute as @a[gamemode=!spectator,scores={djzc444_pd.rclick=1..,djzc444_pd.peace_cd=0},predicate=djzc444_pd:holding_peacemaker] at @s run function djzc444_pd:weapon/peacemaker_trigger
execute as @a[gamemode=!spectator,scores={djzc444_pd.rclick=1..},predicate=djzc444_pd:holding_dagger] run scoreboard players set @s djzc444_pd.dag_hold 6
scoreboard players reset @a[scores={djzc444_pd.rclick=1..}] djzc444_pd.rclick
execute as @a[gamemode=!spectator,scores={djzc444_pd.peace_burst=0,djzc444_pd.peace_mag=1..},predicate=djzc444_pd:holding_peacemaker] at @s run function djzc444_pd:weapon/peacemaker_fire
scoreboard players set @a[scores={djzc444_pd.peace_burst=0}] djzc444_pd.peace_burst -1
execute as @a[gamemode=!spectator] at @s run function djzc444_pd:weapon/scorcher_reload_tick
execute as @a[gamemode=!spectator,scores={djzc444_pd.scorch_hold=1..}] run scoreboard players remove @s djzc444_pd.scorch_hold 1
execute as @a[gamemode=!spectator,scores={djzc444_pd.scorch_hold=1..,djzc444_pd.scorch_cd=0},predicate=djzc444_pd:holding_scorcher_mainhand] at @s run function djzc444_pd:weapon/scorcher_fire
execute as @a[gamemode=!spectator] at @s run function djzc444_pd:weapon/peacemaker_reload_tick
execute as @a[gamemode=!spectator] at @s run function djzc444_pd:weapon/scythe_tick
execute as @a[gamemode=!spectator] at @s run function djzc444_pd:weapon/dagger_tick
execute as @e[type=minecraft:marker,tag=pd_ult_proj] at @s run function djzc444_pd:weapon/ultimatum_proj_tick
function djzc444_pd:weapon/grenade_tick
execute as @a[gamemode=!spectator] at @s run function djzc444_pd:stratagem/entries/ac8_autocannon/ctrl_tick
execute as @a[gamemode=!spectator] at @s run function djzc444_pd:stratagem/entries/ac8_autocannon/reload_tick

# --- Debug 模式：无限战备冷却、无限充能、无限解放者/反器材备弹 ---
execute if score debug djzc.option matches 1 run scoreboard players set @a[tag=pd_diver] djzc444_pd.cd_1 0
execute if score debug djzc.option matches 1 run scoreboard players set @a[tag=pd_diver] djzc444_pd.cd_2 0
execute if score debug djzc.option matches 1 run scoreboard players set @a[tag=pd_diver] djzc444_pd.cd_3 0
execute if score debug djzc.option matches 1 run scoreboard players set @a[tag=pd_diver] djzc444_pd.cd_4 0
execute if score debug djzc.option matches 1 run scoreboard players set @a[tag=pd_diver] djzc444_pd.cd_5 0
execute if score debug djzc.option matches 1 run scoreboard players set @a[tag=pd_diver] djzc444_pd.cd_6 0
execute if score debug djzc.option matches 1 run scoreboard players set @a[tag=pd_diver] djzc444_pd.cd_7 0
execute if score debug djzc.option matches 1 run scoreboard players set @a[tag=pd_diver] djzc444_pd.cd_8 0
execute if score debug djzc.option matches 1 run scoreboard players set @a[tag=pd_diver] djzc444_pd.cd_9 0
execute if score debug djzc.option matches 1 run scoreboard players set @a[tag=pd_diver] djzc444_pd.cd_10 0
execute if score debug djzc.option matches 1 run scoreboard players set @a[tag=pd_diver] djzc444_pd.cd_11 0
execute if score debug djzc.option matches 1 run scoreboard players set @a[tag=pd_diver] djzc444_pd.cd_12 0
execute if score debug djzc.option matches 1 run scoreboard players set @a[tag=pd_diver] djzc444_pd.cd_13 0
execute if score debug djzc.option matches 1 run scoreboard players set @a[tag=pd_diver] djzc444_pd.cd_14 0
execute if score debug djzc.option matches 1 run scoreboard players set @a[tag=pd_diver] djzc444_pd.cd_15 0
execute if score debug djzc.option matches 1 run scoreboard players set @a[tag=pd_diver] djzc444_pd.cd_16 0
execute if score debug djzc.option matches 1 run scoreboard players set @a[tag=pd_diver] djzc444_pd.cd_17 0
execute if score debug djzc.option matches 1 run scoreboard players set @a[tag=pd_diver] djzc444_pd.u_16 5
execute if score debug djzc.option matches 1 run scoreboard players set @a[tag=pd_diver] djzc444_pd.u_1 2
execute if score debug djzc.option matches 1 run scoreboard players set @a[tag=pd_diver] djzc444_pd.u_2 3
execute if score debug djzc.option matches 1 run scoreboard players set @a[tag=pd_diver] djzc444_pd.u_8 3
execute if score debug djzc.option matches 1 run scoreboard players set @a[tag=pd_diver] djzc444_pd.u_12 2
execute if score debug djzc.option matches 1 run scoreboard players set @a djzc444_pd.lib_ammo 45
execute if score debug djzc.option matches 1 run scoreboard players set @a djzc444_pd.lib_mags 8
execute if score debug djzc.option matches 1 run scoreboard players set @a djzc444_pd.amr_ammo 25
execute if score debug djzc.option matches 1 run scoreboard players set @a djzc444_pd.ac_mag 10
execute if score debug djzc.option matches 1 run scoreboard players set @a djzc444_pd.ac_res 60
execute if score debug djzc.option matches 1 run scoreboard players set @a djzc444_pd.dive_cd 0

# --- APW-1 下蹲开镜（非潜兵单位持反器材同样可开镜）---
execute as @a[gamemode=!spectator] run function djzc444_pd:stratagem/entries/apw1_amr/scope_tick

execute as @a[tag=!pd_dropping,scores={djzc444_pd.drop_invul=1}] run attribute @s minecraft:fall_damage_multiplier base set 1.0
scoreboard players remove @a[scores={djzc444_pd.drop_invul=1..}] djzc444_pd.drop_invul 1
execute as @a[tag=pd_dropping] at @s run function djzc444_pd:drop/tick
function djzc444_pd:stratagem/tick
function djzc444_pd:advancement/tick
execute as @a[tag=pd_pelican_bailout] if predicate djzc444_pd:on_ground run advancement grant @s only djzc444_pd:polardivers/pelican_bailout
execute as @a[tag=pd_pelican_bailout] if predicate djzc444_pd:on_ground run tag @s remove pd_pelican_bailout
scoreboard players add #clock djzc444_pd.tick20 1
execute if score #clock djzc444_pd.tick20 matches 20.. run scoreboard players set #clock djzc444_pd.tick20 0

# 放在武器 HUD 后面，击杀后短时显示分数
execute if score #running djzc444_pd.pve matches 1 as @a[scores={djzc444_pd.pve_msg=1..}] run title @s actionbar [{text:"击杀 +",color:"green"},{score:{name:"#kill",objective:"djzc.option"}},{text:"  ·  本局得分 ",color:"gold"},{score:{name:"@s",objective:"djzc.score"}}]
scoreboard players remove @a[scores={djzc444_pd.pve_msg=1..}] djzc444_pd.pve_msg 1
