$dialog show @s {\
 type:"multi_action",pause:false,columns:3,title:[{text:"▌ 极地潜兵 ",color:"gold",bold:true},{text:"作战整备",color:"dark_gray"}],\
 body:[{type:"plain_message",width:380,contents:[{text:"护甲  $(armor)   ",color:"yellow"},{text:"进攻  $(r)   ",color:"yellow"},{text:"防御  $(g)   ",color:"yellow"},{text:"支援  $(b)",color:"yellow"}]},\
 {type:"plain_message",width:440,contents:{text:"护甲 / 韧性 / EPF　｜　轻甲 15/0/19 迅捷 I　·　中甲 15/0/20 常速　·　重甲 19/9/20 缓慢 I",color:"gold"}},\
 {type:"plain_message",width:440,contents:{text:"AR-23 解放者　伤害 14　·　每 5 tick 一发　·　180 发",color:"yellow"}},\
 {type:"plain_message",width:440,contents:{text:"潜兵治疗针 ×4　·　服用 0.5 秒　·　生命恢复 IV 3 秒　·　冷却 12 秒",color:"yellow"}},\
 {type:"plain_message",width:440,contents:{text:"飞鹰 500kg ↑→↓↓↓　　哨戒机枪 ↓↑→→↑　　R-36 爆裂铳 ↓←↓↑→↓",color:"gold"}}],\
 actions:[\
 {label:{text:"轻甲",color:"gold"},action:{type:"run_command",command:"trigger djzc444_pd.ui set 1"}},\
 {label:{text:"中甲",color:"gold"},action:{type:"run_command",command:"trigger djzc444_pd.ui set 2"}},\
 {label:{text:"重甲",color:"gold"},action:{type:"run_command",command:"trigger djzc444_pd.ui set 3"}},\
 {label:{text:"飞鹰 500kg",color:"yellow"},action:{type:"run_command",command:"trigger djzc444_pd.ui set 11"}},\
 {label:{text:"哨戒机枪",color:"yellow"},action:{type:"run_command",command:"trigger djzc444_pd.ui set 21"}},\
 {label:{text:"R-36 爆裂铳",color:"yellow"},action:{type:"run_command",command:"trigger djzc444_pd.ui set 31"}},\
 {label:{text:"清空进攻",color:"yellow"},action:{type:"run_command",command:"trigger djzc444_pd.ui set 10"}},\
 {label:{text:"清空防御",color:"yellow"},action:{type:"run_command",command:"trigger djzc444_pd.ui set 20"}},\
 {label:{text:"清空支援",color:"yellow"},action:{type:"run_command",command:"trigger djzc444_pd.ui set 30"}},\
 {label:{text:"确认部署",color:"gold"},action:{type:"run_command",command:"trigger djzc444_pd.ui set 99"}}]}
