$dialog show @s {\
 type:"multi_action",pause:false,columns:2,title:[{text:"▌ 请选择投掷物 ",color:"gray",bold:true},{text:"· 手雷位",color:"dark_gray"}],\
 body:[{type:"plain_message",width:420,contents:[{text:"当前投掷物：",color:"gray"},{text:"$(grenade)",color:"dark_gray"}]},\
 {type:"plain_message",width:420,contents:{text:"投掷物手雷将在 Alpha 2.0 后续更新中实装，当前默认留空。",color:"gray"}}],\
 actions:[\
 {label:{text:"留空 (暂未实装)",color:"gray"},action:{type:"run_command",command:"trigger djzc444_pd.ui set 50"}},\
 {label:{text:"返回主整备界面",color:"aqua",bold:true},action:{type:"run_command",command:"trigger djzc444_pd.ui set 100"}}]\
}
