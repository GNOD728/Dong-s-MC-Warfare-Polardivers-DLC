$dialog show @s {\
 type:"multi_action",pause:false,columns:2,\
 title:[{text:"▌ 极地潜兵 ",color:"gold",bold:true},{text:"1.0.7.1-1219-Alpha1.9",color:"dark_gray"}],\
 body:[\
  {type:"plain_message",width:380,contents:[{text:"当前模式：",color:"yellow"},{text:"$(state)",color:"$(sc)",bold:true},{text:"   ｜   重载欢迎提示：",color:"gray"},{text:"$(prompt)",color:"$(pc)"}]},\
  {type:"plain_message",width:380,contents:{text:"关闭提醒后，仍可随时在「冬战成员用书」右下角或「冬战管理用书」中开关 DLC。",color:"gray"}}\
 ],\
 actions:[\
  {label:{text:"加载极地潜兵 DLC (OP)",color:"gold",bold:true},action:{type:"run_command",command:"function djzc444_pd:dlc/enable"}},\
  {label:{text:"使用原版冬战 (OP)",color:"yellow"},action:{type:"run_command",command:"function djzc444_pd:dlc/disable"}},\
  {label:{text:"不再提醒（关闭重载弹窗）",color:"gray"},action:{type:"run_command",command:"trigger djzc444_pd.dlc set 4"}},\
  {label:{text:"恢复重载提醒",color:"aqua"},action:{type:"run_command",command:"trigger djzc444_pd.dlc set 5"}}\
 ]}
