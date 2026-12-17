# 宏函数：拼接方向串、推进数字编码，并进入匹配。
# 参数：uid / old / arrow / digit
$data modify storage djzc444_pd:stratagem seq.u$(uid) set value "$(old)$(arrow)"
scoreboard players add @s djzc444_pd.seq_code 0
scoreboard players operation @s djzc444_pd.seq_code *= #10 djzc444_pd.const
$scoreboard players add @s djzc444_pd.seq_code $(digit)
scoreboard players add @s djzc444_pd.seq_len 1
scoreboard players set @s djzc444_pd.in_lock 1
playsound minecraft:ui.button.click master @s ~ ~ ~ 0.35 1.6
$title @s actionbar {text:"",extra:[{text:"战备输入 ",color:"gold"},{text:"$(old)$(arrow)",color:"white"}]}
function djzc444_pd:stratagem/input/check
function djzc444_pd:stratagem/hud/refresh
