# 个人 HUD 刷新（以玩家身份执行）。
# 标题直接展示：战备名 + 方向指令码 + [×N / 就绪 / 剩余秒数]，未装备显示“空”。

# 兜底：槽位/冷却分数缺失时补 0，避免宏与运算读到空值。
execute unless score @s djzc444_pd.cd_r matches 0.. run scoreboard players set @s djzc444_pd.cd_r 0
execute unless score @s djzc444_pd.cd_g matches 0.. run scoreboard players set @s djzc444_pd.cd_g 0
execute unless score @s djzc444_pd.cd_b matches 0.. run scoreboard players set @s djzc444_pd.cd_b 0
execute unless score @s djzc444_pd.uses_r matches 0.. run scoreboard players set @s djzc444_pd.uses_r 2
execute unless score @s djzc444_pd.slot_r matches 0.. run scoreboard players set @s djzc444_pd.slot_r 0
execute unless score @s djzc444_pd.slot_g matches 0.. run scoreboard players set @s djzc444_pd.slot_g 0
execute unless score @s djzc444_pd.slot_b matches 0.. run scoreboard players set @s djzc444_pd.slot_b 0

data modify storage djzc444_pd:stratagem hud set value {uid:0,p:"r",id:0,cd:0,n:0,r_name:"空",r_code:"",r_color:"dark_gray",r_state:"未装备",r_sc:"dark_gray",g_name:"空",g_code:"",g_color:"dark_gray",g_state:"未装备",g_sc:"dark_gray",b_name:"空",b_code:"",b_color:"dark_gray",b_state:"未装备",b_sc:"dark_gray",hint:"",vis:"false",value:0,bar_color:"yellow"}
execute store result storage djzc444_pd:stratagem hud.uid int 1 run scoreboard players get @s djzc444_pd.uid

# --- 进攻槽：飞鹰 500kg ---
execute store result storage djzc444_pd:stratagem hud.id int 1 run scoreboard players get @s djzc444_pd.slot_r
data modify storage djzc444_pd:stratagem hud.p set value "r"
execute if score @s djzc444_pd.slot_r matches 1.. run function djzc444_pd:stratagem/hud/lookup with storage djzc444_pd:stratagem hud
execute if score @s djzc444_pd.slot_r matches 1.. run data modify storage djzc444_pd:stratagem hud.r_state set value "就绪"
execute if score @s djzc444_pd.slot_r matches 1.. run data modify storage djzc444_pd:stratagem hud.r_sc set value "green"
execute store result storage djzc444_pd:stratagem hud.cd int 1 run scoreboard players get @s djzc444_pd.cd_r
execute if score @s djzc444_pd.slot_r matches 1.. if score @s djzc444_pd.cd_r matches 1.. run function djzc444_pd:stratagem/hud/secs with storage djzc444_pd:stratagem hud
execute if score @s djzc444_pd.slot_r matches 1.. if score @s djzc444_pd.cd_r matches 1.. run data modify storage djzc444_pd:stratagem hud.r_sc set value "red"
execute store result storage djzc444_pd:stratagem hud.n int 1 run scoreboard players get @s djzc444_pd.uses_r
execute if score @s djzc444_pd.slot_r matches 1.. if score @s djzc444_pd.cd_r matches 0 run function djzc444_pd:stratagem/hud/charges with storage djzc444_pd:stratagem hud

# --- 防御槽：A/MG-43 哨戒机枪 ---
execute store result storage djzc444_pd:stratagem hud.id int 1 run scoreboard players get @s djzc444_pd.slot_g
data modify storage djzc444_pd:stratagem hud.p set value "g"
execute if score @s djzc444_pd.slot_g matches 1.. run function djzc444_pd:stratagem/hud/lookup with storage djzc444_pd:stratagem hud
execute if score @s djzc444_pd.slot_g matches 1.. run data modify storage djzc444_pd:stratagem hud.g_state set value "就绪"
execute if score @s djzc444_pd.slot_g matches 1.. run data modify storage djzc444_pd:stratagem hud.g_sc set value "green"
execute store result storage djzc444_pd:stratagem hud.cd int 1 run scoreboard players get @s djzc444_pd.cd_g
execute if score @s djzc444_pd.slot_g matches 1.. if score @s djzc444_pd.cd_g matches 1.. run function djzc444_pd:stratagem/hud/secs with storage djzc444_pd:stratagem hud
execute if score @s djzc444_pd.slot_g matches 1.. if score @s djzc444_pd.cd_g matches 1.. run data modify storage djzc444_pd:stratagem hud.g_sc set value "yellow"

# --- 支援槽：R-36 爆裂铳 ---
execute store result storage djzc444_pd:stratagem hud.id int 1 run scoreboard players get @s djzc444_pd.slot_b
data modify storage djzc444_pd:stratagem hud.p set value "b"
execute if score @s djzc444_pd.slot_b matches 1.. run function djzc444_pd:stratagem/hud/lookup with storage djzc444_pd:stratagem hud
execute if score @s djzc444_pd.slot_b matches 1.. run data modify storage djzc444_pd:stratagem hud.b_state set value "就绪"
execute if score @s djzc444_pd.slot_b matches 1.. run data modify storage djzc444_pd:stratagem hud.b_sc set value "green"
execute store result storage djzc444_pd:stratagem hud.cd int 1 run scoreboard players get @s djzc444_pd.cd_b
execute if score @s djzc444_pd.slot_b matches 1.. if score @s djzc444_pd.cd_b matches 1.. run function djzc444_pd:stratagem/hud/secs with storage djzc444_pd:stratagem hud
execute if score @s djzc444_pd.slot_b matches 1.. if score @s djzc444_pd.cd_b matches 1.. run data modify storage djzc444_pd:stratagem hud.b_sc set value "aqua"

# --- 输入提示 ---
execute if score @s djzc444_pd.seq_len matches 1.. if predicate djzc444_pd:holding_caller run function djzc444_pd:stratagem/hud/read_code with storage djzc444_pd:stratagem hud
execute if score @s djzc444_pd.seq_len matches 1.. if predicate djzc444_pd:holding_caller run function djzc444_pd:stratagem/hud/hint with storage djzc444_pd:stratagem hud

# --- 可见性：手持呼叫器，或任意战备冷却中 ---
execute if predicate djzc444_pd:holding_caller run data modify storage djzc444_pd:stratagem hud.vis set value "true"
execute if score @s djzc444_pd.cd_r matches 1.. run data modify storage djzc444_pd:stratagem hud.vis set value "true"
execute if score @s djzc444_pd.cd_g matches 1.. run data modify storage djzc444_pd:stratagem hud.vis set value "true"
execute if score @s djzc444_pd.cd_b matches 1.. run data modify storage djzc444_pd:stratagem hud.vis set value "true"
execute if entity @s[gamemode=spectator] run data modify storage djzc444_pd:stratagem hud.vis set value "false"

# --- 进度条：100 = 全部就绪，0 = 最长冷却刚结束 ---
scoreboard players set #hud_max djzc444_pd.hud_calc 0

scoreboard players operation #hud_t djzc444_pd.hud_calc = @s djzc444_pd.cd_r
scoreboard players operation #hud_t djzc444_pd.hud_calc *= #100 djzc444_pd.const
scoreboard players operation #hud_t djzc444_pd.hud_calc /= #60 djzc444_pd.const
execute if score #hud_t djzc444_pd.hud_calc > #hud_max djzc444_pd.hud_calc run scoreboard players operation #hud_max djzc444_pd.hud_calc = #hud_t djzc444_pd.hud_calc

scoreboard players operation #hud_t djzc444_pd.hud_calc = @s djzc444_pd.cd_g
scoreboard players operation #hud_t djzc444_pd.hud_calc *= #100 djzc444_pd.const
scoreboard players operation #hud_t djzc444_pd.hud_calc /= #90 djzc444_pd.const
execute if score #hud_t djzc444_pd.hud_calc > #hud_max djzc444_pd.hud_calc run scoreboard players operation #hud_max djzc444_pd.hud_calc = #hud_t djzc444_pd.hud_calc

scoreboard players operation #hud_t djzc444_pd.hud_calc = @s djzc444_pd.cd_b
scoreboard players operation #hud_t djzc444_pd.hud_calc *= #100 djzc444_pd.const
scoreboard players operation #hud_t djzc444_pd.hud_calc /= #75 djzc444_pd.const
execute if score #hud_t djzc444_pd.hud_calc > #hud_max djzc444_pd.hud_calc run scoreboard players operation #hud_max djzc444_pd.hud_calc = #hud_t djzc444_pd.hud_calc

scoreboard players set #hud_val djzc444_pd.hud_calc 100
scoreboard players operation #hud_val djzc444_pd.hud_calc -= #hud_max djzc444_pd.hud_calc
execute if score #hud_val djzc444_pd.hud_calc matches ..-1 run scoreboard players set #hud_val djzc444_pd.hud_calc 0
execute store result storage djzc444_pd:stratagem hud.value int 1 run scoreboard players get #hud_val djzc444_pd.hud_calc

# 进度条颜色：优先显示正在冷却的类型。
execute if score @s djzc444_pd.cd_r matches 1.. run data modify storage djzc444_pd:stratagem hud.bar_color set value "red"
execute if score @s djzc444_pd.cd_r matches 0 if score @s djzc444_pd.cd_g matches 1.. run data modify storage djzc444_pd:stratagem hud.bar_color set value "green"
execute if score @s djzc444_pd.cd_r matches 0 if score @s djzc444_pd.cd_g matches 0 if score @s djzc444_pd.cd_b matches 1.. run data modify storage djzc444_pd:stratagem hud.bar_color set value "blue"

function djzc444_pd:stratagem/hud/render with storage djzc444_pd:stratagem hud
