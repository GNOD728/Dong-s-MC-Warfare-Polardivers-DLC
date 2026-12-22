execute unless entity @s[tag=pd_editing] run return run scoreboard players reset @s djzc444_pd.ui
execute unless score debug djzc.option matches 1 unless predicate djzc444:height_under40 run return run scoreboard players reset @s djzc444_pd.ui
execute if score @s djzc444_pd.ui matches 99 run return run function djzc444_pd:class/confirm

# 子页面导航（100=主界面, 101=一号位, 102=二号位, 103=投掷物, 104=护甲, 105=战备）
execute if score @s djzc444_pd.ui matches 100 run return run function djzc444_pd:dialog/loadout_menu
execute if score @s djzc444_pd.ui matches 101 run return run function djzc444_pd:dialog/sub_primary_menu
execute if score @s djzc444_pd.ui matches 102 run return run function djzc444_pd:dialog/sub_secondary_menu
execute if score @s djzc444_pd.ui matches 103 run return run function djzc444_pd:dialog/sub_grenade_menu
execute if score @s djzc444_pd.ui matches 104 run return run function djzc444_pd:dialog/sub_armor_menu
execute if score @s djzc444_pd.ui matches 105 run return run function djzc444_pd:dialog/sub_stratagem_menu

# 预设操作（201..203 保存/读取预设, 211..213 清空预设, 220 锁定/解锁预设）
execute if score @s djzc444_pd.ui matches 201..203 run scoreboard players set #preset_slot djzc444_pd.calc 1
execute if score @s djzc444_pd.ui matches 202 run scoreboard players set #preset_slot djzc444_pd.calc 2
execute if score @s djzc444_pd.ui matches 203 run scoreboard players set #preset_slot djzc444_pd.calc 3
execute if score @s djzc444_pd.ui matches 201..203 run function djzc444_pd:class/preset_handle
execute if score @s djzc444_pd.ui matches 201..203 run return run function djzc444_pd:dialog/loadout_menu

execute if score @s djzc444_pd.ui matches 211..213 run scoreboard players set #preset_slot djzc444_pd.calc 1
execute if score @s djzc444_pd.ui matches 212 run scoreboard players set #preset_slot djzc444_pd.calc 2
execute if score @s djzc444_pd.ui matches 213 run scoreboard players set #preset_slot djzc444_pd.calc 3
execute if score @s djzc444_pd.ui matches 211..213 run function djzc444_pd:class/preset_clear
execute if score @s djzc444_pd.ui matches 211..213 run return run function djzc444_pd:dialog/loadout_menu

execute if score @s djzc444_pd.ui matches 220 run function djzc444_pd:class/preset_toggle_lock
execute if score @s djzc444_pd.ui matches 220 run return run function djzc444_pd:dialog/loadout_menu

# 一号位/二号位/投掷物选择（30..34 主武器, 40..43 副武器, 50..52 投掷物）
execute if score @s djzc444_pd.ui matches 30 run scoreboard players set @s djzc444_pd.pick_primary 0
execute if score @s djzc444_pd.ui matches 31 run scoreboard players set @s djzc444_pd.pick_primary 1
execute if score @s djzc444_pd.ui matches 32 run scoreboard players set @s djzc444_pd.pick_primary 2
execute if score @s djzc444_pd.ui matches 33 run scoreboard players set @s djzc444_pd.pick_primary 3
execute if score @s djzc444_pd.ui matches 34 run scoreboard players set @s djzc444_pd.pick_primary 4
execute if score @s djzc444_pd.ui matches 30..34 run return run function djzc444_pd:dialog/sub_primary_menu
execute if score @s djzc444_pd.ui matches 40 run scoreboard players set @s djzc444_pd.pick_secondary 0
execute if score @s djzc444_pd.ui matches 41 run scoreboard players set @s djzc444_pd.pick_secondary 1
execute if score @s djzc444_pd.ui matches 42 run scoreboard players set @s djzc444_pd.pick_secondary 2
execute if score @s djzc444_pd.ui matches 43 run scoreboard players set @s djzc444_pd.pick_secondary 3
execute if score @s djzc444_pd.ui matches 40..43 run return run function djzc444_pd:dialog/sub_secondary_menu
execute if score @s djzc444_pd.ui matches 50 run scoreboard players set @s djzc444_pd.pick_grenade 0
execute if score @s djzc444_pd.ui matches 51 run scoreboard players set @s djzc444_pd.pick_grenade 1
execute if score @s djzc444_pd.ui matches 52 run scoreboard players set @s djzc444_pd.pick_grenade 2
execute if score @s djzc444_pd.ui matches 50..52 run return run function djzc444_pd:dialog/sub_grenade_menu

# 护甲选择（1=轻甲, 2=中甲, 3=重甲）
execute if score @s djzc444_pd.ui matches 1..3 run tag @s remove pd_pick_light
execute if score @s djzc444_pd.ui matches 1..3 run tag @s remove pd_pick_medium
execute if score @s djzc444_pd.ui matches 1..3 run tag @s remove pd_pick_heavy
execute if score @s djzc444_pd.ui matches 1 run tag @s add pd_pick_light
execute if score @s djzc444_pd.ui matches 2 run tag @s add pd_pick_medium
execute if score @s djzc444_pd.ui matches 3 run tag @s add pd_pick_heavy
execute if score @s djzc444_pd.ui matches 1..3 run return run function djzc444_pd:dialog/sub_armor_menu

# 一键清空所有战备槽（ui=10）
execute if score @s djzc444_pd.ui matches 10 run scoreboard players set @s djzc444_pd.pick_r 0
execute if score @s djzc444_pd.ui matches 10 run scoreboard players set @s djzc444_pd.pick_g 0
execute if score @s djzc444_pd.ui matches 10 run scoreboard players set @s djzc444_pd.pick_b 0
execute if score @s djzc444_pd.ui matches 10 run scoreboard players set @s djzc444_pd.pick_4 0
execute if score @s djzc444_pd.ui matches 10 run return run function djzc444_pd:dialog/sub_stratagem_menu

# 自由添加任意战备到空槽位（11..27 → 战备 ID 1..17）
scoreboard players set #add djzc444_pd.calc 0
execute if score @s djzc444_pd.ui matches 11 run scoreboard players set #add djzc444_pd.calc 1
execute if score @s djzc444_pd.ui matches 12 run scoreboard players set #add djzc444_pd.calc 2
execute if score @s djzc444_pd.ui matches 13 run scoreboard players set #add djzc444_pd.calc 3
execute if score @s djzc444_pd.ui matches 14 run scoreboard players set #add djzc444_pd.calc 4
execute if score @s djzc444_pd.ui matches 16 run scoreboard players set #add djzc444_pd.calc 6
execute if score @s djzc444_pd.ui matches 17 run scoreboard players set #add djzc444_pd.calc 7
execute if score @s djzc444_pd.ui matches 18 run scoreboard players set #add djzc444_pd.calc 8
execute if score @s djzc444_pd.ui matches 19 run scoreboard players set #add djzc444_pd.calc 9
execute if score @s djzc444_pd.ui matches 20 run scoreboard players set #add djzc444_pd.calc 10
execute if score @s djzc444_pd.ui matches 21 run scoreboard players set #add djzc444_pd.calc 11
execute if score @s djzc444_pd.ui matches 22 run scoreboard players set #add djzc444_pd.calc 12
execute if score @s djzc444_pd.ui matches 23 run scoreboard players set #add djzc444_pd.calc 13
execute if score @s djzc444_pd.ui matches 24 run scoreboard players set #add djzc444_pd.calc 14
execute if score @s djzc444_pd.ui matches 25 run scoreboard players set #add djzc444_pd.calc 15
execute if score @s djzc444_pd.ui matches 26 run scoreboard players set #add djzc444_pd.calc 16
execute if score @s djzc444_pd.ui matches 27 run scoreboard players set #add djzc444_pd.calc 17
execute if score #add djzc444_pd.calc matches 1..17 run function djzc444_pd:class/pick_slot
execute if score #add djzc444_pd.calc matches 1..17 run return run function djzc444_pd:dialog/sub_stratagem_menu

function djzc444_pd:dialog/loadout_menu
