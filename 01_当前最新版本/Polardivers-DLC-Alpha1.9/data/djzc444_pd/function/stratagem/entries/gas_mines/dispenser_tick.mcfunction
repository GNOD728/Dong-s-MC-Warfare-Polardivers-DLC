# 旋转布雷器每 tick 驱动：前 24 tick 边以 15°/tick 旋转一圈边向内环(2.8格)/中环(5.2格)/外环(7.6格)交替辐射抛洒 24 枚毒气地雷；抛完后驻留展示 5 秒自动销毁。
scoreboard players operation #cur_pid djzc444_pd.pid = @s djzc444_pd.pid

execute if score @s djzc444_pd.fuse matches 1.. run tp @s ~ ~ ~ ~15 0
execute if score @s djzc444_pd.fuse matches 1.. at @s as @e[type=block_display,tag=pd_gd_vis] if score @s djzc444_pd.pid = #cur_pid djzc444_pd.pid run tp @s ~ ~ ~ ~ 0
execute if score @s djzc444_pd.fuse matches 1.. run particle minecraft:dust{color:[0.65,1.0,0.1],scale:1.2} ~ ~1.3 ~ 0.35 0.2 0.35 0 6 force
execute if score @s djzc444_pd.fuse matches 1.. run playsound minecraft:block.dispenser.launch master @a[distance=..32] ~ ~ ~ 0.55 1.35

# 按 24 个精确旋转辐射方位（内环 R=2.8 / 中环 R=5.2 / 外环 R=7.6 三环错位交替）布置地雷
execute if score @s djzc444_pd.fuse matches 24 run function djzc444_pd:stratagem/entries/gas_mines/place_probe {dx:"0.0",dz:"2.8"}
execute if score @s djzc444_pd.fuse matches 23 run function djzc444_pd:stratagem/entries/gas_mines/place_probe {dx:"1.3",dz:"5.0"}
execute if score @s djzc444_pd.fuse matches 22 run function djzc444_pd:stratagem/entries/gas_mines/place_probe {dx:"3.8",dz:"6.6"}
execute if score @s djzc444_pd.fuse matches 21 run function djzc444_pd:stratagem/entries/gas_mines/place_probe {dx:"2.0",dz:"2.0"}
execute if score @s djzc444_pd.fuse matches 20 run function djzc444_pd:stratagem/entries/gas_mines/place_probe {dx:"4.5",dz:"2.6"}
execute if score @s djzc444_pd.fuse matches 19 run function djzc444_pd:stratagem/entries/gas_mines/place_probe {dx:"7.3",dz:"2.0"}
execute if score @s djzc444_pd.fuse matches 18 run function djzc444_pd:stratagem/entries/gas_mines/place_probe {dx:"2.8",dz:"0.0"}
execute if score @s djzc444_pd.fuse matches 17 run function djzc444_pd:stratagem/entries/gas_mines/place_probe {dx:"5.0",dz:"-1.3"}
execute if score @s djzc444_pd.fuse matches 16 run function djzc444_pd:stratagem/entries/gas_mines/place_probe {dx:"6.6",dz:"-3.8"}
execute if score @s djzc444_pd.fuse matches 15 run function djzc444_pd:stratagem/entries/gas_mines/place_probe {dx:"2.0",dz:"-2.0"}
execute if score @s djzc444_pd.fuse matches 14 run function djzc444_pd:stratagem/entries/gas_mines/place_probe {dx:"2.6",dz:"-4.5"}
execute if score @s djzc444_pd.fuse matches 13 run function djzc444_pd:stratagem/entries/gas_mines/place_probe {dx:"2.0",dz:"-7.3"}
execute if score @s djzc444_pd.fuse matches 12 run function djzc444_pd:stratagem/entries/gas_mines/place_probe {dx:"0.0",dz:"-2.8"}
execute if score @s djzc444_pd.fuse matches 11 run function djzc444_pd:stratagem/entries/gas_mines/place_probe {dx:"-1.3",dz:"-5.0"}
execute if score @s djzc444_pd.fuse matches 10 run function djzc444_pd:stratagem/entries/gas_mines/place_probe {dx:"-3.8",dz:"-6.6"}
execute if score @s djzc444_pd.fuse matches 9 run function djzc444_pd:stratagem/entries/gas_mines/place_probe {dx:"-2.0",dz:"-2.0"}
execute if score @s djzc444_pd.fuse matches 8 run function djzc444_pd:stratagem/entries/gas_mines/place_probe {dx:"-4.5",dz:"-2.6"}
execute if score @s djzc444_pd.fuse matches 7 run function djzc444_pd:stratagem/entries/gas_mines/place_probe {dx:"-7.3",dz:"-2.0"}
execute if score @s djzc444_pd.fuse matches 6 run function djzc444_pd:stratagem/entries/gas_mines/place_probe {dx:"-2.8",dz:"0.0"}
execute if score @s djzc444_pd.fuse matches 5 run function djzc444_pd:stratagem/entries/gas_mines/place_probe {dx:"-5.0",dz:"1.3"}
execute if score @s djzc444_pd.fuse matches 4 run function djzc444_pd:stratagem/entries/gas_mines/place_probe {dx:"-6.6",dz:"3.8"}
execute if score @s djzc444_pd.fuse matches 3 run function djzc444_pd:stratagem/entries/gas_mines/place_probe {dx:"-2.0",dz:"2.0"}
execute if score @s djzc444_pd.fuse matches 2 run function djzc444_pd:stratagem/entries/gas_mines/place_probe {dx:"-2.6",dz:"4.5"}
execute if score @s djzc444_pd.fuse matches 1 run function djzc444_pd:stratagem/entries/gas_mines/place_probe {dx:"-2.0",dz:"7.3"}

execute if score @s djzc444_pd.fuse matches 1.. run scoreboard players remove @s djzc444_pd.fuse 1
scoreboard players remove @s djzc444_pd.life 1
execute if score @s djzc444_pd.life matches ..0 as @e[type=block_display,tag=pd_gd_vis] if score @s djzc444_pd.pid = #cur_pid djzc444_pd.pid run kill @s
execute if score @s djzc444_pd.life matches ..0 run kill @s
