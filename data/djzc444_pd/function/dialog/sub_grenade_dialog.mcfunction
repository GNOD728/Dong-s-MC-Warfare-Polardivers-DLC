$dialog show @s {\
 type:"multi_action",pause:false,columns:2,title:[{text:"▌ 请选择投掷物 ",color:"green",bold:true},{text:"· 手雷位",color:"dark_gray"}],\
 body:[{type:"plain_message",width:440,contents:[{text:"当前投掷物：",color:"gray"},{text:"$(grenade)",color:"$(cg)"}]}],\
 actions:[\
 {label:{text:"G-12 高爆弹",color:"red"},tooltip:{text:"初始4发 · 丢出3s后引爆 · 65点爆炸伤害 · 半径4m",color:"red"},action:{type:"run_command",command:"trigger djzc444_pd.ui set 51"}},\
 {label:{text:"G-4 毒气榴弹",color:"green"},tooltip:{text:"初始4发 · 丢出2.5s后5伤/1m引爆 · 展开半径7m×高2.5m毒雾(25魔法伤/s · 兼容防化服)",color:"green"},action:{type:"run_command",command:"trigger djzc444_pd.ui set 52"}},\
 {label:{text:"留空",color:"gray"},action:{type:"run_command",command:"trigger djzc444_pd.ui set 50"}},\
 {label:{text:"返回主整备界面",color:"aqua",bold:true},action:{type:"run_command",command:"trigger djzc444_pd.ui set 100"}}]\
}
