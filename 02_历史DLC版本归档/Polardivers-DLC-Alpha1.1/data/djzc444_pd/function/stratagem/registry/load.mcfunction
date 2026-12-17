# ============================================================
# 战备注册表
# 这里是“数据”入口：新增战备时先在这里登记元数据。
# 槽位类型：r=进攻(红) / g=防御(绿) / b=支援(蓝)
# code 是输入序列数字编码：1=↑ 2=↓ 3=← 4=→
# arrows 是 HUD 上直接展示的方向指令码。
#
# r1/g1/b1 的编号即槽位分数 slot_r/slot_g/slot_b 的取值。
# 以后同一类型加第二件战备时，登记 r2/g2/b2，
# 并把入口函数与匹配标签补上即可（见 stratagem/README.md）。
# ============================================================

data modify storage djzc444_pd:stratagem defs set value {}

data modify storage djzc444_pd:stratagem defs.r1 set value {id:"eagle_500kg",type:"r",code:14222,len:5,name:"飞鹰 500kg",short:"飞鹰",arrows:"↑→↓↓↓",color:"red",cd:60}
data modify storage djzc444_pd:stratagem defs.g1 set value {id:"sentry_mg43",type:"g",code:21441,len:5,name:"A/MG-43 哨戒机枪",short:"机枪",arrows:"↓↑→→↑",color:"green",cd:90}
data modify storage djzc444_pd:stratagem defs.b1 set value {id:"r36_eruptor",type:"b",code:232142,len:6,name:"R-36 爆裂铳",short:"爆裂铳",arrows:"↓←↓↑→↓",color:"aqua",cd:100}
