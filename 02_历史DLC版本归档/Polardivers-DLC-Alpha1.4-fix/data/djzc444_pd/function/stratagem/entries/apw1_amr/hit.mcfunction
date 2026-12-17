# APW-1 命中结算：使用原版穿盾伤害类型 minecraft:indirect_magic（100% 穿盾且支持 /reload 热加载，无火焰）
# 目标穿戴任意下界合金盔甲 → 45 伤（反器材破甲）；否则 20 伤。
execute as @e[tag=pd_amr_hit,distance=..4,sort=nearest,limit=1] if predicate djzc444_pd:wearing_netherite run damage @s 45 minecraft:indirect_magic by @a[tag=pd_shooter,limit=1]
execute as @e[tag=pd_amr_hit,distance=..4,sort=nearest,limit=1] unless predicate djzc444_pd:wearing_netherite run damage @s 20 minecraft:indirect_magic by @a[tag=pd_shooter,limit=1]

execute at @e[tag=pd_amr_hit,distance=..4,sort=nearest,limit=1] run particle minecraft:crit ~ ~1 ~ 0.3 0.4 0.3 0.15 12 force
execute if entity @e[tag=pd_amr_hit,distance=..4,predicate=djzc444_pd:wearing_netherite] run playsound minecraft:entity.item.break player @s ~ ~ ~ 0.8 0.9
playsound minecraft:entity.arrow.hit_player player @s ~ ~ ~ 0.8 1.0
tag @e[tag=pd_amr_hit,distance=..4] remove pd_amr_hit
