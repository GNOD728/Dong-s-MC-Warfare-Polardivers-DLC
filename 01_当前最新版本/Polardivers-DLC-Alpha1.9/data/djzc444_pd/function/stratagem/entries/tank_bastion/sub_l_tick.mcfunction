# 左副驾驶位每 tick 驱动（@s = 左副驾玩家）：按住空格探头攻击（可受击），松开空格缩回舱内（无敌）
tag @s add pd_bastion_crew_cur
execute if predicate djzc444_pd:input_jump run tag @e[type=horse,tag=pd_bastion_cur,limit=1] add pd_sub_l_peek
execute if predicate djzc444_pd:input_jump run effect clear @s minecraft:resistance
execute unless predicate djzc444_pd:input_jump run tag @s add pd_in_mech
execute unless predicate djzc444_pd:input_jump run effect give @s minecraft:resistance 1 4 true

execute if score #clock djzc444_pd.tick20 matches 0 if predicate djzc444_pd:input_jump run title @s actionbar {text:"[堡垒·左副驾] ▲ 探头作战中（会受到外界伤害 · 松开空格缩回舱内）",color:"yellow"}
execute if score #clock djzc444_pd.tick20 matches 10 if predicate djzc444_pd:input_jump run title @s actionbar {text:"[堡垒·左副驾] ▲ 探头作战中（会受到外界伤害 · 松开空格缩回舱内）",color:"yellow"}
execute if score #clock djzc444_pd.tick20 matches 0 unless predicate djzc444_pd:input_jump run title @s actionbar {text:"[堡垒·左副驾] ▼ 装甲舱内掩蔽（无敌 · 按住空格探头攻击）",color:"aqua"}
execute if score #clock djzc444_pd.tick20 matches 10 unless predicate djzc444_pd:input_jump run title @s actionbar {text:"[堡垒·左副驾] ▼ 装甲舱内掩蔽（无敌 · 按住空格探头攻击）",color:"aqua"}
