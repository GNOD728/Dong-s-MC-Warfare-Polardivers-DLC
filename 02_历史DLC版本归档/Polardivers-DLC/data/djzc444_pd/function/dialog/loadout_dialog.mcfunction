$dialog show @s {\
 type:"multi_action",pause:false,columns:3,title:[{text:"▌ 极地潜兵 ",color:"gold",bold:true},{text:"作战整备",color:"dark_gray"}],\
 body:[{type:"plain_message",width:380,contents:[{text:"护甲  $(armor)   ",color:"yellow"},{text:"进攻  $(r)   ",color:"red"},{text:"防御  $(g)   ",color:"green"},{text:"支援  $(b)",color:"aqua"}]}],\
 actions:[\
 {label:{text:"轻甲",color:"gold"},action:{type:"run_command",command:"trigger djzc444_pd.ui set 1"}},\
 {label:{text:"中甲",color:"gold"},action:{type:"run_command",command:"trigger djzc444_pd.ui set 2"}},\
 {label:{text:"重甲",color:"gold"},action:{type:"run_command",command:"trigger djzc444_pd.ui set 3"}},\
 {label:{text:"飞鹰 500kg",color:"red"},action:{type:"run_command",command:"trigger djzc444_pd.ui set 11"}},\
 {label:{text:"哨戒机枪",color:"green"},action:{type:"run_command",command:"trigger djzc444_pd.ui set 21"}},\
 {label:{text:"爆裂铳",color:"aqua"},action:{type:"run_command",command:"trigger djzc444_pd.ui set 31"}},\
 {label:{text:"清空进攻",color:"yellow"},action:{type:"run_command",command:"trigger djzc444_pd.ui set 10"}},\
 {label:{text:"清空防御",color:"yellow"},action:{type:"run_command",command:"trigger djzc444_pd.ui set 20"}},\
 {label:{text:"清空支援",color:"yellow"},action:{type:"run_command",command:"trigger djzc444_pd.ui set 30"}},\
 {label:{text:"确认部署",color:"gold"},action:{type:"run_command",command:"trigger djzc444_pd.ui set 99"}}]}
