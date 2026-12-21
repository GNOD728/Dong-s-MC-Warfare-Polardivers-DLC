# 宏函数：根据统一战备 ID $(id) (1..11) 更新槽位 $(p) (r/g/b 代表 1/2/3 号槽) 的冷却/次数/可见性与进度条占比。
# 严格注意：Minecraft 宏函数中只有包含 $(变量) 的行才能以 $ 开头！
function djzc444_pd:stratagem/hud/lookup with storage djzc444_pd:stratagem hud
$scoreboard players operation #slot_cd djzc444_pd.hud_calc = @s djzc444_pd.cd_$(id)

# 默认就绪状态
$data modify storage djzc444_pd:stratagem hud.$(p)_state set value "就绪"
$data modify storage djzc444_pd:stratagem hud.$(p)_sc set value "green"

# 若为飞鹰 500kg (id=1)、飞鹰空袭 (id=2) 或解放者外骨骼 (id=8) 且就绪，显示剩余次数 ×N
execute if score #slot_cd djzc444_pd.hud_calc matches 0 if score #slot_id djzc444_pd.hud_calc matches 1 store result storage djzc444_pd:stratagem hud.n int 1 run scoreboard players get @s djzc444_pd.u_1
execute if score #slot_cd djzc444_pd.hud_calc matches 0 if score #slot_id djzc444_pd.hud_calc matches 1 run function djzc444_pd:stratagem/hud/charges with storage djzc444_pd:stratagem hud
execute if score #slot_cd djzc444_pd.hud_calc matches 0 if score #slot_id djzc444_pd.hud_calc matches 2 store result storage djzc444_pd:stratagem hud.n int 1 run scoreboard players get @s djzc444_pd.u_2
execute if score #slot_cd djzc444_pd.hud_calc matches 0 if score #slot_id djzc444_pd.hud_calc matches 2 run function djzc444_pd:stratagem/hud/charges with storage djzc444_pd:stratagem hud
execute if score #slot_cd djzc444_pd.hud_calc matches 0 if score #slot_id djzc444_pd.hud_calc matches 8 if score @s djzc444_pd.u_8 matches 1.. store result storage djzc444_pd:stratagem hud.n int 1 run scoreboard players get @s djzc444_pd.u_8
execute if score #slot_cd djzc444_pd.hud_calc matches 0 if score #slot_id djzc444_pd.hud_calc matches 8 if score @s djzc444_pd.u_8 matches 1.. run function djzc444_pd:stratagem/hud/charges with storage djzc444_pd:stratagem hud
$execute if score #slot_id djzc444_pd.hud_calc matches 8 if score @s djzc444_pd.u_8 matches 0 run data modify storage djzc444_pd:stratagem hud.$(p)_state set value "已耗尽"
$execute if score #slot_id djzc444_pd.hud_calc matches 8 if score @s djzc444_pd.u_8 matches 0 run data modify storage djzc444_pd:stratagem hud.$(p)_sc set value "dark_gray"
execute if score #slot_cd djzc444_pd.hud_calc matches 0 if score #slot_id djzc444_pd.hud_calc matches 12 if score @s djzc444_pd.u_12 matches 1.. store result storage djzc444_pd:stratagem hud.n int 1 run scoreboard players get @s djzc444_pd.u_12
execute if score #slot_cd djzc444_pd.hud_calc matches 0 if score #slot_id djzc444_pd.hud_calc matches 12 if score @s djzc444_pd.u_12 matches 1.. run function djzc444_pd:stratagem/hud/charges with storage djzc444_pd:stratagem hud
$execute if score #slot_id djzc444_pd.hud_calc matches 12 if score @s djzc444_pd.u_12 matches 0 run data modify storage djzc444_pd:stratagem hud.$(p)_state set value "已耗尽"
$execute if score #slot_id djzc444_pd.hud_calc matches 12 if score @s djzc444_pd.u_12 matches 0 run data modify storage djzc444_pd:stratagem hud.$(p)_sc set value "dark_gray"
execute if score #slot_cd djzc444_pd.hud_calc matches 0 if score #slot_id djzc444_pd.hud_calc matches 16 store result storage djzc444_pd:stratagem hud.n int 1 run scoreboard players get @s djzc444_pd.u_16
execute if score #slot_cd djzc444_pd.hud_calc matches 0 if score #slot_id djzc444_pd.hud_calc matches 16 run function djzc444_pd:stratagem/hud/charges with storage djzc444_pd:stratagem hud

# 若在冷却中：显示剩余秒数、保持 BossBar 可见，并更新进度条最大占比与颜色
execute if score #slot_cd djzc444_pd.hud_calc matches 1.. store result storage djzc444_pd:stratagem hud.cd int 1 run scoreboard players get #slot_cd djzc444_pd.hud_calc
execute if score #slot_cd djzc444_pd.hud_calc matches 1.. run function djzc444_pd:stratagem/hud/secs with storage djzc444_pd:stratagem hud
$execute if score #slot_cd djzc444_pd.hud_calc matches 1.. run data modify storage djzc444_pd:stratagem hud.$(p)_sc set value "yellow"
execute if score #slot_cd djzc444_pd.hud_calc matches 1.. run data modify storage djzc444_pd:stratagem hud.vis set value "true"

# 计算冷却占比（按各自最大冷却：60 / 45 / 90 / 120 / 75 / 75 / 165）
scoreboard players operation #hud_t djzc444_pd.hud_calc = #slot_cd djzc444_pd.hud_calc
scoreboard players operation #hud_t djzc444_pd.hud_calc *= #100 djzc444_pd.const
execute if score #slot_id djzc444_pd.hud_calc matches 1 run scoreboard players operation #hud_t djzc444_pd.hud_calc /= #60 djzc444_pd.const
execute if score #slot_id djzc444_pd.hud_calc matches 2 run scoreboard players operation #hud_t djzc444_pd.hud_calc /= #45 djzc444_pd.const
execute if score #slot_id djzc444_pd.hud_calc matches 3 run scoreboard players operation #hud_t djzc444_pd.hud_calc /= #90 djzc444_pd.const
execute if score #slot_id djzc444_pd.hud_calc matches 4 run scoreboard players operation #hud_t djzc444_pd.hud_calc /= #120 djzc444_pd.const
execute if score #slot_id djzc444_pd.hud_calc matches 5..6 run scoreboard players operation #hud_t djzc444_pd.hud_calc /= #75 djzc444_pd.const
execute if score #slot_id djzc444_pd.hud_calc matches 7 run scoreboard players operation #hud_t djzc444_pd.hud_calc /= #165 djzc444_pd.const
execute if score #slot_id djzc444_pd.hud_calc matches 8 run scoreboard players operation #hud_t djzc444_pd.hud_calc /= #180 djzc444_pd.const
execute if score #slot_id djzc444_pd.hud_calc matches 9 run scoreboard players operation #hud_t djzc444_pd.hud_calc /= #120 djzc444_pd.const
execute if score #slot_id djzc444_pd.hud_calc matches 10 run scoreboard players operation #hud_t djzc444_pd.hud_calc /= #32 djzc444_pd.const
execute if score #slot_id djzc444_pd.hud_calc matches 11 run scoreboard players operation #hud_t djzc444_pd.hud_calc /= #90 djzc444_pd.const
execute if score #slot_id djzc444_pd.hud_calc matches 12 run scoreboard players operation #hud_t djzc444_pd.hud_calc /= #240 djzc444_pd.const
execute if score #slot_id djzc444_pd.hud_calc matches 13 run scoreboard players operation #hud_t djzc444_pd.hud_calc /= #180 djzc444_pd.const
execute if score #slot_id djzc444_pd.hud_calc matches 14 run scoreboard players operation #hud_t djzc444_pd.hud_calc /= #380 djzc444_pd.const
execute if score #slot_id djzc444_pd.hud_calc matches 15 run scoreboard players operation #hud_t djzc444_pd.hud_calc /= #180 djzc444_pd.const
execute if score #slot_id djzc444_pd.hud_calc matches 16 run scoreboard players operation #hud_t djzc444_pd.hud_calc /= #30 djzc444_pd.const
execute if score #slot_id djzc444_pd.hud_calc matches 17 run scoreboard players operation #hud_t djzc444_pd.hud_calc /= #100 djzc444_pd.const
execute if score #hud_t djzc444_pd.hud_calc > #hud_max djzc444_pd.hud_calc run scoreboard players operation #hud_max djzc444_pd.hud_calc = #hud_t djzc444_pd.hud_calc
execute if score #slot_cd djzc444_pd.hud_calc matches 1.. if score #slot_id djzc444_pd.hud_calc matches 1..2 run data modify storage djzc444_pd:stratagem hud.bar_color set value "red"
execute if score #slot_cd djzc444_pd.hud_calc matches 1.. if score #slot_id djzc444_pd.hud_calc matches 7 run data modify storage djzc444_pd:stratagem hud.bar_color set value "red"
execute if score #slot_cd djzc444_pd.hud_calc matches 1.. if score #slot_id djzc444_pd.hud_calc matches 15..16 run data modify storage djzc444_pd:stratagem hud.bar_color set value "red"
execute if score #slot_cd djzc444_pd.hud_calc matches 1.. if score #slot_id djzc444_pd.hud_calc matches 3..4 run data modify storage djzc444_pd:stratagem hud.bar_color set value "green"
execute if score #slot_cd djzc444_pd.hud_calc matches 1.. if score #slot_id djzc444_pd.hud_calc matches 10 run data modify storage djzc444_pd:stratagem hud.bar_color set value "green"
execute if score #slot_cd djzc444_pd.hud_calc matches 1.. if score #slot_id djzc444_pd.hud_calc matches 17 run data modify storage djzc444_pd:stratagem hud.bar_color set value "green"
execute if score #slot_cd djzc444_pd.hud_calc matches 1.. if score #slot_id djzc444_pd.hud_calc matches 5..6 run data modify storage djzc444_pd:stratagem hud.bar_color set value "blue"
execute if score #slot_cd djzc444_pd.hud_calc matches 1.. if score #slot_id djzc444_pd.hud_calc matches 8..9 run data modify storage djzc444_pd:stratagem hud.bar_color set value "blue"
execute if score #slot_cd djzc444_pd.hud_calc matches 1.. if score #slot_id djzc444_pd.hud_calc matches 11..14 run data modify storage djzc444_pd:stratagem hud.bar_color set value "blue"
