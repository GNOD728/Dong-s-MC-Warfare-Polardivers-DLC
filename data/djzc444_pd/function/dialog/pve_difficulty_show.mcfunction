$dialog show @s {\
 type:"multi_action",pause:false,columns:2,title:[{text:"▌ 极地潜兵 PVE ",color:"gold",bold:true},{text:"选择难度 (1-10，仅 OP)",color:"red"}],\
 body:[{type:"plain_message",width:440,contents:[{text:"$(enemy) ｜ 当前难度：",color:"gray"},{text:"$(diff) / 10",color:"red",bold:true},{text:"  ｜  机器人按档位投放基础数量的 65% 至 95%。每 4 名非旁观 CT 玩家一组，不足 4 人算一组，怪物 T 阵营进攻，坚守至时间结束！启动器需敌军持续入侵约 4 秒，守军进入 7 米内即可暂停。",color:"yellow"}]}],\
 actions:[\
 {label:{text:"难度 1 · 易如反掌",color:"green"},tooltip:{text:"基础生命倍率 80% · 上限 1024 · 基础每组每 3 秒补 1 只 · 每波 36 秒 · 间隔 8 秒",color:"green"},action:{type:"run_command",command:"function djzc444_pd:pve/ui {id:11}"}},\
 {label:{text:"难度 2 · 简单",color:"green"},tooltip:{text:"基础生命倍率 85% · 上限 1024 · 基础每组每 2 秒补 1 只 · 每波 32 秒 · 间隔 7 秒",color:"green"},action:{type:"run_command",command:"function djzc444_pd:pve/ui {id:12}"}},\
 {label:{text:"难度 3 · 普通",color:"aqua"},tooltip:{text:"基础生命倍率 90% · 上限 1024 · 基础每组每 2 秒补 2 只 · 每波 20 秒 · 间隔 6 秒",color:"aqua"},action:{type:"run_command",command:"function djzc444_pd:pve/ui {id:13}"}},\
 {label:{text:"难度 4 · 充满挑战",color:"aqua"},tooltip:{text:"基础生命倍率 95% · 上限 1024 · 基础每组每 2 秒补 3 只 · 每波 20 秒 · 间隔 5 秒",color:"aqua"},action:{type:"run_command",command:"function djzc444_pd:pve/ui {id:14}"}},\
 {label:{text:"难度 5 · 困难",color:"yellow"},tooltip:{text:"基础生命倍率 100% · 上限 1024 · 基础每组每 1 秒补 2 只 · 每波 20 秒 · 间隔 4 秒",color:"yellow"},action:{type:"run_command",command:"function djzc444_pd:pve/ui {id:15}"}},\
 {label:{text:"难度 6 · 极端",color:"yellow"},tooltip:{text:"基础生命倍率 100% · 上限 1024 · 基础每组每 1 秒补 3 只 · 每波 16 秒 · 间隔 3 秒",color:"yellow"},action:{type:"run_command",command:"function djzc444_pd:pve/ui {id:16}"}},\
 {label:{text:"难度 7 · 玩命任务",color:"gold"},tooltip:{text:"基础生命倍率 100% · 上限 1024 · 基础每组每 1 秒补 3 只 · 每波 20 秒 · 间隔 2 秒",color:"gold"},action:{type:"run_command",command:"function djzc444_pd:pve/ui {id:17}"}},\
 {label:{text:"难度 8 · 不可能的任务",color:"gold"},tooltip:{text:"基础生命倍率 105% · 上限 1024 · 基础每组每 1 秒补 4 只 · 每波 20 秒 · 连续增援",color:"gold"},action:{type:"run_command",command:"function djzc444_pd:pve/ui {id:18}"}},\
 {label:{text:"难度 9 · 绝境",color:"red"},tooltip:{text:"基础生命倍率 105% · 上限 1024 · 基础每组每 1 秒补 5 只 · 每波 20 秒 · 连续增援",color:"red"},action:{type:"run_command",command:"function djzc444_pd:pve/ui {id:19}"}},\
 {label:{text:"难度 10 · 超级绝地俯冲",color:"dark_red",bold:true},tooltip:{text:"基础生命倍率 110% · 上限 1024 · 基础每组每 1 秒补 6 只 · 每波 20 秒 · 连续增援",color:"dark_red"},action:{type:"run_command",command:"function djzc444_pd:pve/ui {id:20}"}},\
 {label:{text:"关闭 PVE 模式（恢复 PVP）",color:"gray"},action:{type:"run_command",command:"function djzc444_pd:pve/ui {id:2}"}}]\
}
