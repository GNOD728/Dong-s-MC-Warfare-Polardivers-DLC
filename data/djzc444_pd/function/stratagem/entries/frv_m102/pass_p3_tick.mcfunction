# 后右乘员位：车厢内 40% 减伤（抗性 II），按住空格向右侧探身射击（完全受击）
tag @s add pd_frv_crew_cur
scoreboard players add #f_crew djzc444_pd.calc 1
execute if predicate djzc444_pd:input_jump run tag @e[type=horse,tag=pd_frv_cur,limit=1] add pd_p3_peek
execute if predicate djzc444_pd:input_jump run effect clear @s minecraft:resistance
execute unless predicate djzc444_pd:input_jump run effect give @s minecraft:resistance 1 1 true
execute if score #clock djzc444_pd.tick20 matches 0 if predicate djzc444_pd:input_jump run title @s actionbar {text:"[M-102 右后乘员] ▲ 探身射击中（完全受击 · 松开空格缩回车内）",color:"yellow"}
execute if score #clock djzc444_pd.tick20 matches 0 unless predicate djzc444_pd:input_jump run title @s actionbar {text:"[M-102 右后乘员] ■ 车内掩护（40%减伤 · 按住空格探身射击）",color:"aqua"}
