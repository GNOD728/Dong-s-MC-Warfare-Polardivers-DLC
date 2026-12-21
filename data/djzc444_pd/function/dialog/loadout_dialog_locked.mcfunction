$dialog show @s {\
 type:"multi_action",pause:false,columns:3,title:[{text:"▌ 极地潜兵 ",color:"gold",bold:true},{text:"作战整备 · Alpha 2.0",color:"dark_gray"}],\
 body:[{type:"plain_message",width:460,contents:[{text:"剩余时间：",color:"gray"},{text:"$(minute)分$(second)秒  ｜  ",color:"aqua"},{text:"预设状态：",color:"gray"},{text:"$(lock_state)",color:"green"}]},\
 {type:"plain_message",width:460,contents:[{text:"[一号位：",color:"gray"},{text:"$(primary)",color:"yellow"},{text:"] [二号位：",color:"gray"},{text:"$(secondary)",color:"dark_gray"},{text:"] [投掷物：",color:"gray"},{text:"$(grenade)",color:"dark_gray"},{text:"] [护甲：",color:"gray"},{text:"$(armor)",color:"gold"},{text:"]",color:"gray"}]},\
 {type:"plain_message",width:460,contents:[{text:"[战备：",color:"gray"},{text:"$(s1) ",color:"$(c1)"},{text:"$(s2) ",color:"$(c2)"},{text:"$(s3) ",color:"$(c3)"},{text:"$(s4)",color:"$(c4)"},{text:"]",color:"gray"}]},\
 {type:"plain_message",width:460,contents:{text:"当前预设已锁定：点击预设槽 1/2/3 可直接读取整备；如需修改或清空预设请先「解锁预设」。",color:"green"}}],\
 actions:[\
 {label:{text:"请选择一号位武器",color:"yellow"},action:{type:"run_command",command:"trigger djzc444_pd.ui set 101"}},\
 {label:{text:"请选择二号位武器",color:"gray"},tooltip:{text:"暂未实装，当前留空",color:"gray"},action:{type:"run_command",command:"trigger djzc444_pd.ui set 102"}},\
 {label:{text:"请选择投掷物",color:"gray"},tooltip:{text:"暂未实装，当前留空",color:"gray"},action:{type:"run_command",command:"trigger djzc444_pd.ui set 103"}},\
 {label:{text:"请选择护甲",color:"gold"},action:{type:"run_command",command:"trigger djzc444_pd.ui set 104"}},\
 {label:{text:"请选择战备 (4槽)",color:"aqua"},action:{type:"run_command",command:"trigger djzc444_pd.ui set 105"}},\
 {label:{text:"确认部署",color:"green",bold:true},action:{type:"run_command",command:"trigger djzc444_pd.ui set 99"}},\
 {label:{text:"预设槽 1 [$(p1)]",color:"aqua"},tooltip:{text:"点击直接读取预设槽 1 的整备配置",color:"aqua"},action:{type:"run_command",command:"trigger djzc444_pd.ui set 201"}},\
 {label:{text:"预设槽 2 [$(p2)]",color:"aqua"},tooltip:{text:"点击直接读取预设槽 2 的整备配置",color:"aqua"},action:{type:"run_command",command:"trigger djzc444_pd.ui set 202"}},\
 {label:{text:"预设槽 3 [$(p3)]",color:"aqua"},tooltip:{text:"点击直接读取预设槽 3 的整备配置",color:"aqua"},action:{type:"run_command",command:"trigger djzc444_pd.ui set 203"}},\
 {label:{text:"解锁预设",color:"green",bold:true},tooltip:{text:"解锁后可重新保存或清空预设槽",color:"green"},action:{type:"run_command",command:"trigger djzc444_pd.ui set 220"}}]\
}
