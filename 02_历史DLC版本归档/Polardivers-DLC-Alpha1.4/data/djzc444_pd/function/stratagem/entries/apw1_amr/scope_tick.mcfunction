# APW-1 下蹲开镜：手持反器材步枪且潜行时，施加缓慢 V 拉近视野模拟高倍镜；松开或切枪立即解除。
execute if predicate djzc444_pd:holding_amr if predicate djzc444_pd:input_sneak if entity @s[tag=!pd_input_lock] run tag @s add pd_amr_scope
execute if predicate djzc444_pd:holding_amr if predicate djzc444_pd:input_sneak if entity @s[tag=!pd_input_lock] run return run effect give @s minecraft:slowness 1 4 true

execute if entity @s[tag=pd_amr_scope] run effect clear @s minecraft:slowness
tag @s remove pd_amr_scope
