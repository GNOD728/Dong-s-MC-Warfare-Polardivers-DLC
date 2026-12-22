# APW-1 反器材步枪命中结算：使用原版穿盾伤害类型 minecraft:indirect_magic（100% 穿盾且支持 /reload 热加载）
# 接入统一重甲评判（护甲值 >= 17 或机甲/炮台 → 45 伤反器材破甲；常规目标 → 20 伤）。
tag @s add pd_fb_shooter
execute as @e[tag=pd_amr_hit,distance=..4,sort=nearest,limit=1] at @s run function djzc444_pd:weapon/hit_feedback_pre
execute as @e[tag=pd_amr_hit,distance=..4,sort=nearest,limit=1] run function djzc444_pd:stratagem/api/check_heavy
execute as @e[tag=pd_amr_hit,distance=..4,sort=nearest,limit=1,tag=pd_is_heavy] run damage @s 45 minecraft:indirect_magic by @a[tag=pd_shooter,limit=1]
execute as @e[tag=pd_amr_hit,distance=..4,sort=nearest,limit=1,tag=pd_is_heavy] run function djzc444_pd:advancement/check_heavy_kill
execute if entity @e[tag=pd_amr_hit,distance=..4,tag=pd_bb_killed] run advancement grant @a[tag=pd_shooter,limit=1] only djzc444_pd:polardivers/bunker_buster
tag @e[tag=pd_amr_hit,distance=..4] remove pd_bb_killed
execute as @e[tag=pd_amr_hit,distance=..4,sort=nearest,limit=1,tag=!pd_is_heavy] run damage @s 20 minecraft:indirect_magic by @a[tag=pd_shooter,limit=1]
execute as @e[tag=pd_amr_hit,distance=..4,sort=nearest,limit=1] at @s run function djzc444_pd:weapon/hit_feedback_post
tag @s remove pd_fb_shooter

execute at @e[tag=pd_amr_hit,distance=..4,sort=nearest,limit=1] run particle minecraft:crit ~ ~1 ~ 0.3 0.4 0.3 0.15 12 force
execute if entity @e[tag=pd_amr_hit,distance=..4,tag=pd_is_heavy] run playsound minecraft:entity.item.break player @s ~ ~ ~ 0.8 0.9
playsound minecraft:entity.arrow.hit_player player @s ~ ~ ~ 0.8 1.0
tag @e[tag=pd_amr_hit,distance=..4] remove pd_is_heavy
tag @e[tag=pd_amr_hit,distance=..4] remove pd_amr_hit
