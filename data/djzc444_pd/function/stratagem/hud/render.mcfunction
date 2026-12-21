# 宏函数：个人 BossBar 渲染。参数见 hud/refresh 初始化。
# 标题格式：飞鹰 ↑→↓↓↓ [×2]  │  机枪 ↓↑→→↑ [就绪]  │  爆裂铳 ↓←↓↑→↓ [42s]
$bossbar set pd:hud_$(uid) name {text:"",extra:[{text:"▌ ",color:"gold",bold:true},{text:"$(r_name) ",color:"$(r_color)"},{text:"$(r_code) ",color:"gray"},{text:"[$(r_state)]",color:"$(r_sc)"},{text:" │ ",color:"dark_gray"},{text:"$(g_name) ",color:"$(g_color)"},{text:"$(g_code) ",color:"gray"},{text:"[$(g_state)]",color:"$(g_sc)"},{text:" │ ",color:"dark_gray"},{text:"$(b_name) ",color:"$(b_color)"},{text:"$(b_code) ",color:"gray"},{text:"[$(b_state)]",color:"$(b_sc)"},{text:" │ ",color:"dark_gray"},{text:"$(f_name) ",color:"$(f_color)"},{text:"$(f_code) ",color:"gray"},{text:"[$(f_state)]",color:"$(f_sc)"},{text:"  $(hint)",color:"yellow"}]}
$bossbar set pd:hud_$(uid) players @s
$bossbar set pd:hud_$(uid) visible $(vis)
$bossbar set pd:hud_$(uid) color $(bar_color)
$bossbar set pd:hud_$(uid) value $(value)
