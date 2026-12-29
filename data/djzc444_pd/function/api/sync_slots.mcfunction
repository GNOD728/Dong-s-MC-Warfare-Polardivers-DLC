execute unless data storage djzc:api addon_slots.djzc444_pd run data modify storage djzc:api addon_slots.djzc444_pd set value {}

# 成员用书、管理用书与原版地图选择常驻入口
data modify storage djzc:api addon_slots.djzc444_pd.userbook_label_api set value ',{"label":{"text":"极地潜兵 DLC","color":"gold","bold":true},"tooltip":{"text":"打开极地潜兵 DLC 开关与说明面板"},"action":{"type":"run_command","command":"trigger djzc444_pd.dlc set 3"}}'
data modify storage djzc:api addon_slots.djzc444_pd.op_label_api set value ',{"label":{"text":"极地潜兵管理","color":"gold","bold":true},"tooltip":{"text":"极地潜兵 DLC 开关、测试假人、Debug 装备与载具炮台清理"},"action":{"type":"run_command","command":"trigger djzc444_pd.dlc set 18"}}'
data modify storage djzc:api addon_slots.djzc444_pd.map_selection_label_api set value ',{"label":{"text":"冬季战场--极地潜兵DLC--PVE防守模式","color":"red","bold":true},"tooltip":{"text":"仅 OP 可启用 PVE 防守模式并弹出难度 1-10 选择面板（玩家强制 CT，怪物 T 阵营进攻）"},"action":{"type":"run_command","command":"function djzc444_pd:pve/ui {id:1}"}}'
execute if score #enabled djzc444_pd.pve matches 1 run data modify storage djzc:api addon_slots.djzc444_pd.map_selection_body_api set value ',{"type":"plain_message","width":380,"contents":[{"text":"PVE防守模式：","color":"gray"},{"text":"已启用","color":"green","bold":true},{"text":" · 玩家强制 CT · 怪物 T 阵营进攻","color":"yellow"}]}'
execute unless score #enabled djzc444_pd.pve matches 1 run data remove storage djzc:api addon_slots.djzc444_pd.map_selection_body_api

# DLC 启用态：显示状态栏 + 兵种选择入口 + 轨道空降舱入口
execute if score #enabled djzc444_pd.dlc matches 1 run data modify storage djzc:api addon_slots.djzc444_pd.op_body_api set value ',{"type":"plain_message","width":380,"contents":[{"text":"极地潜兵 DLC：","color":"gray"},{"text":"已启用","color":"gold","bold":true},{"text":" (1.0.7.2-1229-Alpha2.1)","color":"yellow"}]}'
execute if score #enabled djzc444_pd.dlc matches 1 run data modify storage djzc:api addon_slots.djzc444_pd.type_choose_status_bar_api set value ',{"text":" | "},{"text":"极地潜兵","color":"gold"}'
execute if score #enabled djzc444_pd.dlc matches 1 run data modify storage djzc:api addon_slots.djzc444_pd.type_choose_label_api set value ',{"label":{"text":"极地潜兵","color":"gold","bold":true},"tooltip":{"text":"民主降临！自由搭配 4 项战备、主副武器、投掷物与预设"},"action":{"type":"run_command","command":"trigger djzc.type_choose set 9"}}'
execute if score #enabled djzc444_pd.dlc matches 1 run data modify storage djzc:api addon_slots.djzc444_pd.tp_system_label_api set value ',{"label":{"text":"轨道空降舱","color":"gold","bold":true},"tooltip":{"text":"仅极地潜兵可用：呼叫空降舱随机空降至战区"},"action":{"type":"run_command","command":"trigger djzc.tp set 21"}}'

# DLC 关闭态：仅保留管理用书状态提示，移除选兵与空降入口
execute unless score #enabled djzc444_pd.dlc matches 1 run data modify storage djzc:api addon_slots.djzc444_pd.op_body_api set value ',{"type":"plain_message","width":380,"contents":[{"text":"极地潜兵 DLC：","color":"gray"},{"text":"已关闭","color":"red"},{"text":" (原版冬战模式)","color":"dark_gray"}]}'
execute unless score #enabled djzc444_pd.dlc matches 1 run data remove storage djzc:api addon_slots.djzc444_pd.type_choose_status_bar_api
execute unless score #enabled djzc444_pd.dlc matches 1 run data remove storage djzc:api addon_slots.djzc444_pd.type_choose_label_api
execute unless score #enabled djzc444_pd.dlc matches 1 run data remove storage djzc:api addon_slots.djzc444_pd.tp_system_label_api

# 保留宿主既有的地图入口，仅在 PVE 挂接，退出时原样恢复
execute if score #enabled djzc444_pd.pve matches 1 unless data storage djzc:api {map_selection_api:"djzc444_pd:dialog/pve_maps"} run function djzc444_pd:pve/map_hook
execute unless score #enabled djzc444_pd.pve matches 1 if data storage djzc:api {map_selection_api:"djzc444_pd:dialog/pve_maps"} run function djzc444_pd:pve/map_restore
function djzc999:api/build
