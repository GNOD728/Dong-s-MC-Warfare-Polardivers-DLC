# 宏函数：读取该玩家当前输入串，再交给 append 拼接。
# 参数：uid / arrow / digit / old（由方向入口写入）
$data modify storage djzc444_pd:stratagem input.old set from storage djzc444_pd:stratagem seq.u$(uid)
function djzc444_pd:stratagem/input/append with storage djzc444_pd:stratagem input
