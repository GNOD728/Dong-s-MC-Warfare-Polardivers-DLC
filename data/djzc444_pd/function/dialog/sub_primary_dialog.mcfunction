$dialog show @s {\
 type:"multi_action",pause:false,columns:2,title:[{text:"▌ 请选择一号位武器 ",color:"yellow",bold:true},{text:"· 主武器",color:"dark_gray"}],\
 body:[{type:"plain_message",width:420,contents:[{text:"当前一号位：",color:"gray"},{text:"$(primary)",color:"yellow"}]},\
 {type:"plain_message",width:420,contents:{text:"标配附带：治疗针 ×4 (恢复X+吸收I) · 金胡萝卜 ×32",color:"gray"}}],\
 actions:[\
 {label:{text:"AR-23 解放者",color:"yellow"},tooltip:{text:"400发突击步枪 · 左键飞扑抗性II (2.5sCD)",color:"yellow"},action:{type:"run_command",command:"trigger djzc444_pd.ui set 31"}},\
 {label:{text:"留空",color:"gray"},tooltip:{text:"不携带一号位主武器",color:"gray"},action:{type:"run_command",command:"trigger djzc444_pd.ui set 30"}},\
 {label:{text:"返回主整备界面",color:"aqua",bold:true},action:{type:"run_command",command:"trigger djzc444_pd.ui set 100"}}]\
}
