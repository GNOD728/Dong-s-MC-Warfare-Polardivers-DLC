$dialog show @s {\
 type:"multi_action",pause:false,columns:2,\
 title:[{text:"▌ 极地潜兵 ",color:"gold",bold:true},{text:"管理员专区 · 1.0.7.1-1219-Alpha1.9",color:"yellow"}],\
 body:[\
  {type:"plain_message",width:420,contents:[{text:"DLC 状态：",color:"gray"},{text:"$(state)",color:"$(sc)",bold:true}]},\
  {type:"plain_message",width:420,contents:{text:"集中管理极地潜兵 DLC 开关、数值测试假人、Debug 快速装备发放以及场上载具/炮台清理。",color:"gray"}}\
 ],\
 actions:[\
  {label:{text:"启用极地潜兵 DLC",color:"gold",bold:true},action:{type:"run_command",command:"function djzc444_pd:dlc/enable"}},\
  {label:{text:"关闭极地潜兵 DLC",color:"red"},action:{type:"run_command",command:"function djzc444_pd:dlc/disable"}},\
  {label:{text:"快速获取潜兵战备/装备 (Debug)",color:"aqua",bold:true},tooltip:{text:"仅 Debug 模式可用：一键直接领取全部 13 项战备与潜兵标配装备，无需搓招",color:"aqua"},action:{type:"run_command",command:"trigger djzc444_pd.dlc set 20"}},\
  {label:{text:"一键领取潜兵标配 (Debug)",color:"gold"},tooltip:{text:"仅 Debug 模式可用：一键补齐解放者+4治疗针+32金胡萝卜+呼叫器",color:"gold"},action:{type:"run_command",command:"trigger djzc444_pd.dlc set 32"}},\
  {label:{text:"数值测试假人刷怪蛋面板",color:"yellow",bold:true},action:{type:"run_command",command:"trigger djzc444_pd.dlc set 6"}},\
  {label:{text:"机器人测试部署",color:"red"},action:{type:"run_command",command:"function djzc444_pd:pve/bot/menu"}},\
  {label:{text:"PVE 袭击怪物刷怪蛋面板",color:"red",bold:true},tooltip:{text:"领取 7 种 PVE 强化袭击势力刷怪蛋，并支持一键清场",color:"red"},action:{type:"run_command",command:"function djzc444_pd:dialog/pve_eggs_dialog"}},\
  {label:{text:"清除全部测试假人",color:"red"},action:{type:"run_command",command:"function djzc444_pd:dummy/clear"}},\
  {label:{text:"一键清理所有载具",color:"aqua"},action:{type:"run_command",command:"function djzc444_pd:admin/clear_vehicles"}},\
  {label:{text:"一键清理所有炮台与地雷",color:"green"},action:{type:"run_command",command:"function djzc444_pd:admin/clear_sentries"}},\
  {label:{text:"一键清理炮台+载具",color:"red",bold:true},action:{type:"run_command",command:"function djzc444_pd:admin/clear_all_deployables"}},\
  {label:{text:"返回冬战管理用书",color:"gray"},action:{type:"run_command",command:"function djzc444:dialog/op_router"}}\
 ]}
