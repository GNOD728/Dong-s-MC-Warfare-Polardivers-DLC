# 同轴重机枪命中：12 点直射伤害（友伤开启，敌对目标归属驾驶员击杀）
execute if entity @s[team=CT] as @e[tag=pd_b_mg_hit,team=!CT,limit=1] run damage @s 12 minecraft:arrow by @a[tag=pd_b_mg_shooter,limit=1]
execute if entity @s[team=CT] as @e[tag=pd_b_mg_hit,team=CT,limit=1] run damage @s 12 minecraft:arrow
execute if entity @s[team=T] as @e[tag=pd_b_mg_hit,team=!T,limit=1] run damage @s 12 minecraft:arrow by @a[tag=pd_b_mg_shooter,limit=1]
execute if entity @s[team=T] as @e[tag=pd_b_mg_hit,team=T,limit=1] run damage @s 12 minecraft:arrow
execute if entity @s[team=] as @e[tag=pd_b_mg_hit,limit=1] run damage @s 12 minecraft:arrow by @a[tag=pd_b_mg_shooter,limit=1]

execute at @e[tag=pd_b_mg_hit,limit=1] run particle minecraft:crit ~ ~1 ~ 0.2 0.2 0.2 0.1 6 force
playsound minecraft:entity.arrow.hit_player player @s ~ ~ ~ 0.45 1.3
tag @e[tag=pd_b_mg_hit] remove pd_b_mg_hit
