execute if score @s djzc444_pd.preset_lock matches 1 run return run function djzc444_pd:class/preset_unlock_msg
scoreboard players set @s djzc444_pd.preset_lock 1
tellraw @s {text:"▌ 已锁定预设：现在点击预设槽 1/2/3 可直接读取对应整备。",color:"red"}
