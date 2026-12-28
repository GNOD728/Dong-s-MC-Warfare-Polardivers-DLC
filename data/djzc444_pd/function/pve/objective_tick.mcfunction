# C/D 启动器 7m 自动解锁（每 10 tick 执行一次）
execute if score B+ djzc.gameflow matches 1 run function djzc444_pd:pve/starter_check with storage djzc:map c1
execute if score B+ djzc.gameflow matches 1 run function djzc444_pd:pve/starter_check with storage djzc:map c2
execute if score B+ djzc.gameflow matches 1 run function djzc444_pd:pve/starter_check with storage djzc:map c3

execute if score C+ djzc.gameflow matches 1 run function djzc444_pd:pve/starter_check with storage djzc:map d1
execute if score C+ djzc.gameflow matches 1 run function djzc444_pd:pve/starter_check with storage djzc:map d2
execute if score C+ djzc.gameflow matches 1 run function djzc444_pd:pve/starter_check with storage djzc:map d3
