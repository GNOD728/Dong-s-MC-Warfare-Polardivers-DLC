# 每位潜水员每 tick 的输入采集。
# 手持战备呼叫器（主手/副手）即进入搓招模式（无需按住 Shift，便于兼容深板岩等键位 Mod）。
# W=↑(1) S=↓(2) A=←(3) D=→(4)；切换离开呼叫器自动清除未完成序列。
# in_lock 保证“按住一个方向”只算一次输入。

# 正在整备界面时不要吞掉移动键。
execute if entity @s[tag=pd_editing] run return run function djzc444_pd:stratagem/input/idle

execute unless predicate djzc444_pd:holding_caller run return run function djzc444_pd:stratagem/input/idle

# 仅在玩家主动按住 Shift 时锁定水平移动；未按住 Shift 时不施加缓慢。
execute if predicate djzc444_pd:input_sneak run tag @s add pd_input_lock
execute if predicate djzc444_pd:input_sneak run effect give @s minecraft:slowness 1 6 true
execute unless predicate djzc444_pd:input_sneak if entity @s[tag=pd_input_lock] run effect clear @s minecraft:slowness
execute unless predicate djzc444_pd:input_sneak run tag @s remove pd_input_lock

execute if score @s djzc444_pd.in_lock matches 0 if predicate djzc444_pd:input_w run function djzc444_pd:stratagem/input/up
execute if score @s djzc444_pd.in_lock matches 0 if predicate djzc444_pd:input_s run function djzc444_pd:stratagem/input/down
execute if score @s djzc444_pd.in_lock matches 0 if predicate djzc444_pd:input_a run function djzc444_pd:stratagem/input/left
execute if score @s djzc444_pd.in_lock matches 0 if predicate djzc444_pd:input_d run function djzc444_pd:stratagem/input/right

# 所有方向键都松开后，允许下一次输入。
execute unless predicate djzc444_pd:input_w unless predicate djzc444_pd:input_s unless predicate djzc444_pd:input_a unless predicate djzc444_pd:input_d run scoreboard players set @s djzc444_pd.in_lock 0
