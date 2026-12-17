# 宏函数：从注册表读取该槽位战备的短名、颜色与方向指令码。参数：p/r/g/b + id
$data modify storage djzc444_pd:stratagem hud.$(p)_name set from storage djzc444_pd:stratagem defs.$(p)$(id).short
$data modify storage djzc444_pd:stratagem hud.$(p)_color set from storage djzc444_pd:stratagem defs.$(p)$(id).color
$data modify storage djzc444_pd:stratagem hud.$(p)_code set from storage djzc444_pd:stratagem defs.$(p)$(id).arrows
