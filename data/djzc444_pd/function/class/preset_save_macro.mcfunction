$data modify storage djzc444_pd:presets u_$(uid).s$(slot) set from storage djzc444_pd:ui preset_ctx
$tellraw @s {text:"▌ 已将当前整备保存至预设槽 $(slot)（点击红色「锁定预设」即可一键读取）。",color:"green"}
