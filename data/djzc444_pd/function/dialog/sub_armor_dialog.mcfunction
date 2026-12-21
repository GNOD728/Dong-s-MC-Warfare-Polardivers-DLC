$dialog show @s {\
 type:"multi_action",pause:false,columns:2,title:[{text:"▌ 请选择护甲 ",color:"gold",bold:true},{text:"· 盔甲配置",color:"dark_gray"}],\
 body:[{type:"plain_message",width:420,contents:[{text:"当前护甲：",color:"gray"},{text:"$(armor)",color:"gold"}]},\
 {type:"plain_message",width:420,contents:{text:"未选择护甲时默认配备中甲；其余护甲被动词条将在 Alpha 2.0 后续实装。",color:"gray"}}],\
 actions:[\
 {label:{text:"轻甲 (+20%移速)",color:"gold"},action:{type:"run_command",command:"trigger djzc444_pd.ui set 1"}},\
 {label:{text:"中甲 (常速·默认)",color:"gold"},action:{type:"run_command",command:"trigger djzc444_pd.ui set 2"}},\
 {label:{text:"重甲 (-15%移速)",color:"gold"},action:{type:"run_command",command:"trigger djzc444_pd.ui set 3"}},\
 {label:{text:"返回主整备界面",color:"aqua",bold:true},action:{type:"run_command",command:"trigger djzc444_pd.ui set 100"}}]\
}
