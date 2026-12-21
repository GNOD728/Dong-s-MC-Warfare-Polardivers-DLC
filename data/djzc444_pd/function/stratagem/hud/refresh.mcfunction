# 个人 HUD 刷新（支持全自由 3 战备槽任意跨色组合）。
# 标题格式：飞鹰 ↑→↓↓↓ [×2]  │  火箭炮 ↓↑→→← [就绪]  │  反器材 ↓←→↑↓ [42s]

# 兜底初始化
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

data modify storage djzc444_pd:stratagem hud set value {uid:0,id:0,p:"",n:0,cd:0,code:"",r_name:"①空",r_color:"dark_gray",r_code:"",r_state:"未装备",r_sc:"dark_gray",g_name:"②空",g_color:"dark_gray",g_code:"",g_state:"未装备",g_sc:"dark_gray",b_name:"③空",b_color:"dark_gray",b_code:"",b_state:"未装备",b_sc:"dark_gray",f_name:"④空",f_color:"dark_gray",f_code:"",f_state:"未装备",f_sc:"dark_gray",hint:"",vis:"false",value:100,bar_color:"yellow"}
execute store result storage djzc444_pd:stratagem hud.uid int 1 run scoreboard players get @s djzc444_pd.uid
scoreboard players set #hud_max djzc444_pd.hud_calc 0

# --- 1 号槽 (slot_r) ---
scoreboard players operation #slot_id djzc444_pd.hud_calc = @s djzc444_pd.slot_r
execute store result storage djzc444_pd:stratagem hud.id int 1 run scoreboard players get #slot_id djzc444_pd.hud_calc
data modify storage djzc444_pd:stratagem hud.p set value "r"
execute if score #slot_id djzc444_pd.hud_calc matches 1..17 run function djzc444_pd:stratagem/hud/eval_slot with storage djzc444_pd:stratagem hud

# --- 2 号槽 (slot_g) ---
scoreboard players operation #slot_id djzc444_pd.hud_calc = @s djzc444_pd.slot_g
execute store result storage djzc444_pd:stratagem hud.id int 1 run scoreboard players get #slot_id djzc444_pd.hud_calc
data modify storage djzc444_pd:stratagem hud.p set value "g"
execute if score #slot_id djzc444_pd.hud_calc matches 1..17 run function djzc444_pd:stratagem/hud/eval_slot with storage djzc444_pd:stratagem hud

# --- 3 号槽 (slot_b) ---
scoreboard players operation #slot_id djzc444_pd.hud_calc = @s djzc444_pd.slot_b
execute store result storage djzc444_pd:stratagem hud.id int 1 run scoreboard players get #slot_id djzc444_pd.hud_calc
data modify storage djzc444_pd:stratagem hud.p set value "b"
execute if score #slot_id djzc444_pd.hud_calc matches 1..17 run function djzc444_pd:stratagem/hud/eval_slot with storage djzc444_pd:stratagem hud

# --- 4 号槽 (slot_4) ---
scoreboard players operation #slot_id djzc444_pd.hud_calc = @s djzc444_pd.slot_4
execute store result storage djzc444_pd:stratagem hud.id int 1 run scoreboard players get #slot_id djzc444_pd.hud_calc
data modify storage djzc444_pd:stratagem hud.p set value "f"
execute if score #slot_id djzc444_pd.hud_calc matches 1..17 run function djzc444_pd:stratagem/hud/eval_slot with storage djzc444_pd:stratagem hud

# --- 实时输入提示 ---
execute if score @s djzc444_pd.seq_len matches 1.. if predicate djzc444_pd:holding_caller run function djzc444_pd:stratagem/hud/read_code with storage djzc444_pd:stratagem hud
execute if score @s djzc444_pd.seq_len matches 1.. if predicate djzc444_pd:holding_caller run function djzc444_pd:stratagem/hud/hint with storage djzc444_pd:stratagem hud

# --- 可见性：手持呼叫器或任意已装备战备在冷却中 ---
execute if predicate djzc444_pd:holding_caller run data modify storage djzc444_pd:stratagem hud.vis set value "true"
execute if entity @s[gamemode=spectator] run data modify storage djzc444_pd:stratagem hud.vis set value "false"

# --- 进度条计算 ---
scoreboard players set #hud_val djzc444_pd.hud_calc 100
scoreboard players operation #hud_val djzc444_pd.hud_calc -= #hud_max djzc444_pd.hud_calc
execute if score #hud_val djzc444_pd.hud_calc matches ..-1 run scoreboard players set #hud_val djzc444_pd.hud_calc 0
execute store result storage djzc444_pd:stratagem hud.value int 1 run scoreboard players get #hud_val djzc444_pd.hud_calc

function djzc444_pd:stratagem/hud/render with storage djzc444_pd:stratagem hud
