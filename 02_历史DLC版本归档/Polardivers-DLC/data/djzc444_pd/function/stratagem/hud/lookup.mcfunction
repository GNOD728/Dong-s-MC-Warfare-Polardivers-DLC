# 宏函数：从注册表读取该槽位战备的短名与颜色。参数：p/r/g/b + id
$data modify storage djzc444_pd:stratagem hud.$(p)_name set from storage djzc444_pd:stratagem defs.$(p)$(id).short
$data modify storage djzc444_pd:stratagem hud.$(p)_color set from storage djzc444_pd:stratagem defs.$(p)$(id).color
