scoreboard players set @s djzc444_pd.ac_rld 0
scoreboard players set @s djzc444_pd.ac_rld_max 0
tag @s remove pd_ac_reloading
attribute @s minecraft:jump_strength base set 0.42
playsound minecraft:block.note_block.bass player @s ~ ~ ~ 0.5 0.7
title @s actionbar {text:"✖ 已起身，机炮蹲下换弹中断",color:"red"}
