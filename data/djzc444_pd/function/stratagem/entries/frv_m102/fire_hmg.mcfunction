# MG-206 重机枪开火：300 发固定备弹（Debug 无限），10 发/秒（2 tick 间隔），16 伤 + 对重甲/载具 +4 穿甲伤
execute if score @e[type=horse,tag=pd_frv_cur,limit=1] djzc444_pd.m_cdr matches 1.. run return 0
execute if score @e[type=horse,tag=pd_frv_cur,limit=1] djzc444_pd.m_ar matches ..0 run title @s actionbar {text:"[MG-206 重机枪] ✖ 弹药已耗尽 (0/300)",color:"red"}
execute if score @e[type=horse,tag=pd_frv_cur,limit=1] djzc444_pd.m_ar matches ..0 run playsound minecraft:block.dispenser.fail master @s ~ ~ ~ 0.8 0.8
execute if score @e[type=horse,tag=pd_frv_cur,limit=1] djzc444_pd.m_ar matches ..0 run return 0

execute unless score debug djzc.option matches 1 run scoreboard players remove @e[type=horse,tag=pd_frv_cur,limit=1] djzc444_pd.m_ar 1
scoreboard players set @e[type=horse,tag=pd_frv_cur,limit=1] djzc444_pd.m_cdr 2

tag @s add pd_hmg_shooter
scoreboard players set #hmg_steps djzc444_pd.calc 120
execute anchored eyes positioned ^ ^ ^1.2 positioned ~ ~-0.35 ~ run particle minecraft:flame ~ ~ ~ 0.08 0.08 0.08 0.03 4 force
execute anchored eyes positioned ^ ^ ^1.2 positioned ~ ~-0.35 ~ run playsound minecraft:entity.firework_rocket.blast master @a[distance=..64] ~ ~ ~ 0.9 0.72
execute anchored eyes positioned ^ ^ ^1.2 positioned ~ ~-0.35 ~ anchored feet run function djzc444_pd:stratagem/entries/frv_m102/hmg_ray
tag @s remove pd_hmg_shooter
