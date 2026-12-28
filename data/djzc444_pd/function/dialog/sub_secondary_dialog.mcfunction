$dialog show @s {\
 type:"multi_action",pause:false,columns:2,title:[{text:"▌ 请选择二号位武器 ",color:"gold",bold:true},{text:"· 副武器",color:"dark_gray"}],\
 body:[{type:"plain_message",width:440,contents:[{text:"当前二号位：",color:"gray"},{text:"$(secondary)",color:"$(cs)"}]}],\
 actions:[\
 {label:{text:"GP-20 最后通牒",color:"red"},tooltip:{text:"1+1备弹 · 250直击(速度越高越高)+500爆炸(+重甲500) · 初速20m/s抛物线下坠 · 阵亡仅补1发",color:"red"},action:{type:"run_command",command:"trigger djzc444_pd.ui set 41"}},\
 {label:{text:"P-2 和平制造者",color:"yellow"},tooltip:{text:"900RPM · 15+120发 · 10直击伤 · Shift蹲下或空仓自动1.5s换弹",color:"yellow"},action:{type:"run_command",command:"trigger djzc444_pd.ui set 42"}},\
 {label:{text:"LAS-7 匕首",color:"gold"},tooltip:{text:"200格黄色激光 · 10直击/s+5点燃/s · 预热0.2s · 过热15°/s 散热10°/s · 100°换散热器",color:"gold"},action:{type:"run_command",command:"trigger djzc444_pd.ui set 43"}},\
 {label:{text:"留空",color:"gray"},action:{type:"run_command",command:"trigger djzc444_pd.ui set 40"}},\
 {label:{text:"返回主整备界面",color:"aqua",bold:true},action:{type:"run_command",command:"trigger djzc444_pd.ui set 100"}}]\
}
