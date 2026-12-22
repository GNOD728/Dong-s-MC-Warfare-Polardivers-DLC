$dialog show @s {\
 type:"multi_action",pause:false,columns:2,title:[{text:"▌ 请选择一号位武器 ",color:"yellow",bold:true},{text:"· 主武器（均保留左键飞扑）",color:"dark_gray"}],\
 body:[{type:"plain_message",width:440,contents:[{text:"当前一号位：",color:"gray"},{text:"$(primary)",color:"yellow"}]},\
 {type:"plain_message",width:440,contents:{text:"标配附带：治疗针 ×4 (恢复X+吸收I) · 金胡萝卜 ×32",color:"gray"}}],\
 actions:[\
 {label:{text:"AR-23 解放者",color:"yellow"},tooltip:{text:"630RPM · 14伤/发(绕过受击冷却) · 弹匣1+8(45发/匣) · A+D换弹 · 左键飞扑",color:"yellow"},action:{type:"run_command",command:"trigger djzc444_pd.ui set 31"}},\
 {label:{text:"R-36 爆裂铳",color:"aqua"},tooltip:{text:"快速装填II · 64发烟花火箭 · 母弹60伤+12破片 · 左键飞扑",color:"aqua"},action:{type:"run_command",command:"trigger djzc444_pd.ui set 32"}},\
 {label:{text:"PLAS-1 焦土",color:"blue"},tooltip:{text:"连射 350RPM · 20爆炸+7.5直击(0~75格线性衰减) · 20+100发 · A+D换弹2.5s · 左键飞扑",color:"blue"},action:{type:"run_command",command:"trigger djzc444_pd.ui set 33"}},\
 {label:{text:"LAS-5 长柄镰",color:"gold"},tooltip:{text:"200格黄色激光 · 15直击/s+5点燃/s · 预热0.2s · 1+4散热器 · 过热12.5°/s 散热8.5°/s · 左键飞扑",color:"gold"},action:{type:"run_command",command:"trigger djzc444_pd.ui set 34"}},\
 {label:{text:"留空",color:"gray"},tooltip:{text:"不携带一号位主武器",color:"gray"},action:{type:"run_command",command:"trigger djzc444_pd.ui set 30"}},\
 {label:{text:"返回主整备界面",color:"aqua",bold:true},action:{type:"run_command",command:"trigger djzc444_pd.ui set 100"}}]\
}
