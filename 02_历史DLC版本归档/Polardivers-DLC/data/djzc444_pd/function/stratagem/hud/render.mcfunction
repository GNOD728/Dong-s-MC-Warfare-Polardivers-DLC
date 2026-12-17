# 宏函数：个人 BossBar 渲染。参数见 hud/refresh 初始化。
$bossbar set pd:hud_$(uid) name {text:"",extra:[{text:"▌ ",color:"gold",bold:true},{text:"战备 ",color:"gold",bold:true},{text:"$(r_name)",color:"$(r_color)"},{text:" ",color:"white"},{text:"$(r_state)",color:"$(r_sc)"},{text:"  │  ",color:"dark_gray"},{text:"$(g_name)",color:"$(g_color)"},{text:" ",color:"white"},{text:"$(g_state)",color:"$(g_sc)"},{text:"  │  ",color:"dark_gray"},{text:"$(b_name)",color:"$(b_color)"},{text:" ",color:"white"},{text:"$(b_state)",color:"$(b_sc)"},{text:"   "},{text:"$(hint)",color:"yellow"}]}
$bossbar set pd:hud_$(uid) players @s
$bossbar set pd:hud_$(uid) visible $(vis)
$bossbar set pd:hud_$(uid) color $(bar_color)
$bossbar set pd:hud_$(uid) value $(value)
