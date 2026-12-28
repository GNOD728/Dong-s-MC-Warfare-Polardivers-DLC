dialog show @s {\
 type:"multi_action",pause:false,columns:2,\
 title:[{text:"▌ 极地潜兵 ",color:"gold",bold:true},{text:"PVE 袭击怪物刷怪蛋库",color:"red"}],\
 body:[\
  {type:"plain_message",width:440,contents:{text:"管理员点击领取对应 PVE 袭击势力刷怪蛋。放下后自动按当前难度强化血量/护甲/韧性并编入 T 阵营！",color:"gray"}}\
 ],\
 actions:[\
  {label:{text:"掠夺突击兵 (16HP/甲0)",color:"gray"},action:{type:"run_command",command:"function djzc444_pd:pve/admin_egg {id:41}"}},\
  {label:{text:"三连火力手 (20HP/甲2)",color:"yellow"},tooltip:{text:"穿透5级弩，原生触发冬战一键三连",color:"yellow"},action:{type:"run_command",command:"function djzc444_pd:pve/admin_egg {id:42}"}},\
  {label:{text:"斧刃狂战士 (18HP/甲2)",color:"red"},action:{type:"run_command",command:"function djzc444_pd:pve/admin_egg {id:43}"}},\
  {label:{text:"毒药支援兵 (22HP/甲0)",color:"dark_purple"},action:{type:"run_command",command:"function djzc444_pd:pve/admin_egg {id:44}"}},\
  {label:{text:"唤魔精英 (30HP/甲2)",color:"gold"},action:{type:"run_command",command:"function djzc444_pd:pve/admin_egg {id:45}"}},\
  {label:{text:"重甲劫掠兽 (100HP/甲18/韧4)",color:"dark_red",bold:true},tooltip:{text:"触发 pd_is_heavy 重甲判定",color:"dark_red"},action:{type:"run_command",command:"function djzc444_pd:pve/admin_egg {id:46}"}},\
  {label:{text:"袭击队长 (40HP/甲8/韧2)",color:"gold",bold:true},action:{type:"run_command",command:"function djzc444_pd:pve/admin_egg {id:47}"}},\
  {label:{text:"一键领取全部 7 种刷怪蛋",color:"aqua",bold:true},action:{type:"run_command",command:"function djzc444_pd:pve/admin_egg {id:48}"}},\
  {label:{text:"清除场上全部 PVE 怪物",color:"red"},action:{type:"run_command",command:"function djzc444_pd:pve/admin_egg {id:49}"}},\
  {label:{text:"返回潜兵管理专区",color:"gray"},action:{type:"run_command",command:"trigger djzc444_pd.dlc set 18"}}\
 ]}
