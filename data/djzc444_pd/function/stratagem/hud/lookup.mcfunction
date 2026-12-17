# 宏函数：从统一注册表 defs.s$(id) 读取该槽位战备的短名、颜色与方向指令码。参数：p (r/g/b 代表 1/2/3 号槽) + id (1..6)
$data modify storage djzc444_pd:stratagem hud.$(p)_name set from storage djzc444_pd:stratagem defs.s$(id).short
$data modify storage djzc444_pd:stratagem hud.$(p)_color set from storage djzc444_pd:stratagem defs.s$(id).color
$data modify storage djzc444_pd:stratagem hud.$(p)_code set from storage djzc444_pd:stratagem defs.s$(id).arrows
