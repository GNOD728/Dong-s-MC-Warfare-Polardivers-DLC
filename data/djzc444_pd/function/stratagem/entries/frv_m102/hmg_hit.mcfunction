# MG-206 命中结算：16 基础伤 + 对重甲/载具/炮台额外 +4 穿甲伤
execute as @e[tag=pd_hmg_hit,sort=nearest,limit=1] run function djzc444_pd:stratagem/api/check_heavy
execute if score #is_heavy djzc444_pd.calc matches 1 as @e[tag=pd_hmg_hit,sort=nearest,limit=1] run damage @s 20 minecraft:arrow by @p[tag=pd_hmg_shooter]
execute unless score #is_heavy djzc444_pd.calc matches 1 as @e[tag=pd_hmg_hit,sort=nearest,limit=1] run damage @s 16 minecraft:arrow by @p[tag=pd_hmg_shooter]
particle minecraft:crit ~ ~ ~ 0.2 0.2 0.2 0.1 8 force
playsound minecraft:entity.arrow.hit_player master @p[tag=pd_hmg_shooter] ~ ~ ~ 0.65 1.15
tag @e[tag=pd_hmg_hit] remove pd_hmg_hit
