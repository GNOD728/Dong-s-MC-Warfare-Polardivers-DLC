execute unless score #enabled djzc444_pd.pve matches 1 run return run function djzc444:dialog/map_selection_core
dialog show @s {type:"multi_action",pause:false,columns:1,title:{text:"地图选择 · PVE 防守模式"},actions:[\
{label:{text:"冬季战场 · 原版 PVP (OP)",color:"aqua"},action:{type:"run_command",command:"function djzc444_pd:pve/ui {id:2}"}},\
{label:{text:"重新选择敌军 (OP)"},action:{type:"run_command",command:"function djzc444_pd:pve/ui {id:1}"}},\
{label:{text:"冬季战场 · PVE 防守难度",color:"gold"},action:{type:"run_command",command:"trigger djzc444_pd.pve_ui set 30"}},\
{label:{text:"退出 PVE 并选择其他地图 (OP)"},action:{type:"run_command",command:"function djzc444_pd:pve/ui {id:3}"}}]}
