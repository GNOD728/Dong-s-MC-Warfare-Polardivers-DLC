scoreboard players reset @s djzc444_pd.dlc
scoreboard players enable @s djzc444_pd.dlc
dialog show @s {type:"multi_action",pause:false,title:[{text:"▌ 极地潜兵 ",color:"gold",bold:true},{text:"Alpha 1.0",color:"dark_gray"}],body:[{type:"plain_message",contents:{text:"选择本服模式，所有玩家同步切换。",color:"yellow"}}],columns:1,actions:[{label:{text:"加载极地潜兵 DLC",color:"yellow"},action:{type:"run_command",command:"trigger djzc444_pd.dlc set 1"}},{label:{text:"使用原版冬战",color:"gold"},action:{type:"run_command",command:"trigger djzc444_pd.dlc set 2"}}]}
