# 宏函数：向周围 48 格玩家播报本次精确实际掉血，并刷新假人头顶剩余血量。
$tellraw @a[distance=..48] [{text:"[测试假人] ",color:"gold"},{text:"实际伤害 -$(di).$(dd)",color:"red",bold:true},{text:"  ｜  剩余 HP: ",color:"gray"},{text:"$(hi).$(hd) / $(hm)",color:"yellow"}]
$data modify entity @s CustomName set value {text:"测试假人 $(hi).$(hd)/$(hm)",color:"yellow"}
