$dialog show @s {\
 type:"multi_action",pause:false,columns:2,\
 title:[{text:"▌ 极地潜兵 ",color:"gold",bold:true},{text:"数值测试假人刷怪蛋",color:"yellow"}],\
 body:[\
  {type:"plain_message",width:440,contents:[{text:"你当前阵营：",color:"gray"},{text:"$(my_team)",color:"$(my_c)",bold:true},{text:"   →   假人阵营：",color:"gray"},{text:"$(enemy_team)",color:"$(enemy_c)",bold:true}]},\
  {type:"plain_message",width:440,contents:{text:"点击下方按钮领取对应测试假人刷怪蛋，右键任意方块放置；放置后自动切至敌对阵营、白天不自燃、受击精确播报 0.1 掉血。",color:"gray"}}\
 ],\
 actions:[\
  {label:{text:"领取：无甲假人蛋 (200 HP)",color:"white"},tooltip:{text:"0 护甲 · 测原始面板伤害（如解放者14 / 飞鹰80 / 轨道火40+12）",color:"gray"},action:{type:"run_command",command:"trigger djzc444_pd.dlc set 7"}},\
  {label:{text:"一键领取：四档假人蛋 (无/轻/中/重)",color:"gold",bold:true},tooltip:{text:"一次性发放 无甲 / 潜兵轻甲 / 中甲 / 重甲 假人刷怪蛋各 1 个",color:"gold"},action:{type:"run_command",command:"trigger djzc444_pd.dlc set 13"}},\
  {label:{text:"领取：潜兵轻甲蛋 (200 HP)",color:"yellow"},tooltip:{text:"潜兵轻甲（15护甲 / EPF 19 · 保护4+5+5+5）",color:"yellow"},action:{type:"run_command",command:"trigger djzc444_pd.dlc set 14"}},\
  {label:{text:"领取：潜兵中甲蛋 (200 HP)",color:"yellow"},tooltip:{text:"潜兵中甲 / 冬战标配铁甲（15护甲 / EPF 20 · 全保护5）",color:"yellow"},action:{type:"run_command",command:"trigger djzc444_pd.dlc set 8"}},\
  {label:{text:"领取：潜兵重甲蛋 (200 HP)",color:"gold"},tooltip:{text:"潜兵重甲（下界合金头/胸/腿+铁靴 · 19护甲/9韧性/EPF 20，触发反器材45伤）",color:"gold"},action:{type:"run_command",command:"trigger djzc444_pd.dlc set 9"}},\
  {label:{text:"领取：标准铁甲蛋 (20 HP)",color:"aqua"},tooltip:{text:"真实玩家 20 HP + 保护V 铁甲 · 专测实战击杀枪数 / TTK",color:"aqua"},action:{type:"run_command",command:"trigger djzc444_pd.dlc set 10"}},\
  {label:{text:"一键回满假人血量",color:"green"},action:{type:"run_command",command:"trigger djzc444_pd.dlc set 11"}},\
  {label:{text:"一键清除全部假人",color:"red"},action:{type:"run_command",command:"function djzc444_pd:dummy/clear"}}\
 ]}
