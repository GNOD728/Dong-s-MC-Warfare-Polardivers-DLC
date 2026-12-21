$dialog show @s {\
 type:"multi_action",pause:false,columns:2,title:[{text:"▌ 请选择二号位武器 ",color:"gray",bold:true},{text:"· 副武器",color:"dark_gray"}],\
 body:[{type:"plain_message",width:420,contents:[{text:"当前二号位：",color:"gray"},{text:"$(secondary)",color:"dark_gray"}]},\
 {type:"plain_message",width:420,contents:{text:"二号位副武器将在 Alpha 2.0 后续更新中实装，当前默认留空。",color:"gray"}}],\
 actions:[\
 {label:{text:"留空 (暂未实装)",color:"gray"},action:{type:"run_command",command:"trigger djzc444_pd.ui set 40"}},\
 {label:{text:"返回主整备界面",color:"aqua",bold:true},action:{type:"run_command",command:"trigger djzc444_pd.ui set 100"}}]\
}
