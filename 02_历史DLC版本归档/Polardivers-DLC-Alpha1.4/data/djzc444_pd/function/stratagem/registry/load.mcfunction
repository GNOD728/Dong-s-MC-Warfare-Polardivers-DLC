# ============================================================
# 战备注册表（Alpha 1.4：全自由 3 槽，统一战备 ID 1..6）
# s1=飞鹰500kg  s2=飞鹰空袭  s3=哨戒机枪  s4=火箭哨戒炮  s5=R-36爆裂铳  s6=APW-1反器材步枪
# ============================================================

data modify storage djzc444_pd:stratagem defs set value {}

data modify storage djzc444_pd:stratagem defs.s1 set value {id:"eagle_500kg",sid:1,code:14222,len:5,name:"飞鹰 500kg",short:"鹰500",arrows:"↑→↓↓↓",color:"red",cd:60}
data modify storage djzc444_pd:stratagem defs.s2 set value {id:"eagle_airstrike",sid:2,code:1424,len:4,name:"飞鹰空袭",short:"空袭",arrows:"↑→↓→",color:"red",cd:45}
data modify storage djzc444_pd:stratagem defs.s3 set value {id:"sentry_mg43",sid:3,code:21441,len:5,name:"A/MG-43 哨戒机枪",short:"机枪",arrows:"↓↑→→↑",color:"green",cd:90}
data modify storage djzc444_pd:stratagem defs.s4 set value {id:"sentry_rocket",sid:4,code:21443,len:5,name:"A/MLS-4X 火箭哨戒炮",short:"火箭炮",arrows:"↓↑→→←",color:"green",cd:120}
data modify storage djzc444_pd:stratagem defs.s5 set value {id:"r36_eruptor",sid:5,code:232142,len:6,name:"R-36 爆裂铳",short:"爆裂铳",arrows:"↓←↓↑→↓",color:"aqua",cd:75}
data modify storage djzc444_pd:stratagem defs.s6 set value {id:"apw1_amr",sid:6,code:23412,len:5,name:"APW-1 反器材步枪",short:"反器材",arrows:"↓←→↑↓",color:"aqua",cd:75}
