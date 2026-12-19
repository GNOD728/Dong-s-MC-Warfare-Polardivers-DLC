dialog show @s {\
 type:"multi_action",pause:false,columns:3,\
 title:[{text:"▌ 极地潜兵 ",color:"gold",bold:true},{text:"Debug 快速装备库 · Alpha 1.9",color:"aqua"}],\
 body:[\
  {type:"plain_message",width:460,contents:{text:"Debug 专属：点击任意按钮立即获得对应战备球或支援武器（无视槽位与冷却限制，自动启用潜兵武器权限）。",color:"gray"}}\
 ],\
 actions:[\
  {label:{text:"飞鹰500kg",color:"red"},action:{type:"run_command",command:"trigger djzc444_pd.dlc set 21"}},\
  {label:{text:"哨戒机枪",color:"green"},action:{type:"run_command",command:"trigger djzc444_pd.dlc set 24"}},\
  {label:{text:"爆裂铳",color:"aqua"},action:{type:"run_command",command:"trigger djzc444_pd.dlc set 27"}},\
  {label:{text:"飞鹰空袭",color:"red"},action:{type:"run_command",command:"trigger djzc444_pd.dlc set 22"}},\
  {label:{text:"火箭哨戒炮",color:"green"},action:{type:"run_command",command:"trigger djzc444_pd.dlc set 25"}},\
  {label:{text:"反器材步枪",color:"aqua"},action:{type:"run_command",command:"trigger djzc444_pd.dlc set 28"}},\
  {label:{text:"轨道凝固汽油弹",color:"red"},action:{type:"run_command",command:"trigger djzc444_pd.dlc set 23"}},\
  {label:{text:"毒气地雷",color:"green"},action:{type:"run_command",command:"trigger djzc444_pd.dlc set 26"}},\
  {label:{text:"解放者外骨骼",color:"aqua"},action:{type:"run_command",command:"trigger djzc444_pd.dlc set 29"}},\
  {label:{text:"机炮 (Debug免换弹)",color:"aqua"},action:{type:"run_command",command:"trigger djzc444_pd.dlc set 30"}},\
  {label:{text:"矛枪 (快装III)",color:"aqua"},action:{type:"run_command",command:"trigger djzc444_pd.dlc set 31"}},\
  {label:{text:"堡垒坦克歼击车",color:"aqua"},action:{type:"run_command",command:"trigger djzc444_pd.dlc set 33"}},\
  {label:{text:"M-102快速侦察载具",color:"aqua"},action:{type:"run_command",command:"trigger djzc444_pd.dlc set 34"}},\
  {label:{text:"鹈鹕二号空中运输机",color:"aqua"},action:{type:"run_command",command:"trigger djzc444_pd.dlc set 35"}},\
  {label:{text:"轨道激光",color:"red"},action:{type:"run_command",command:"trigger djzc444_pd.dlc set 36"}},\
  {label:{text:"飞鹰扫射",color:"red"},action:{type:"run_command",command:"trigger djzc444_pd.dlc set 37"}},\
  {label:{text:"火焰哨戒炮",color:"green"},action:{type:"run_command",command:"trigger djzc444_pd.dlc set 38"}},\
  {label:{text:"潜兵标配全套",color:"gold",bold:true},action:{type:"run_command",command:"trigger djzc444_pd.dlc set 32"}},\
  {label:{text:"返回潜兵管理专区",color:"gray"},action:{type:"run_command",command:"trigger djzc444_pd.dlc set 18"}}\
 ]}
