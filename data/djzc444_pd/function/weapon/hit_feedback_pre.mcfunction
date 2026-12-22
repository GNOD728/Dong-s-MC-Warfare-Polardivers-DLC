# 借鉴 djzc191 命中反馈：区分有甲/无甲受击音与血量预检（上下文：as <target> at @s，射手带有 tag=pd_fb_shooter）
scoreboard players set #fb_pre djzc444_pd.calc 0
execute if data entity @s Health store result score #fb_pre djzc444_pd.calc run data get entity @s Health 100
scoreboard players operation @s djzc444_pd.hp_pre_hit = #fb_pre djzc444_pd.calc
execute if entity @s[predicate=djzc444_pd:wearing_netherite] run particle minecraft:crit ~ ~1.1 ~ 0.22 0.3 0.22 0.18 8 force
execute if entity @s[predicate=djzc444_pd:wearing_netherite] as @a[tag=pd_fb_shooter,limit=1] at @s run playsound minecraft:block.anvil.place player @s ~ ~ ~ 0.35 1.75
execute unless entity @s[predicate=djzc444_pd:wearing_netherite] run particle minecraft:damage_indicator ~ ~1.1 ~ 0.15 0.2 0.15 0.05 2 force
execute unless entity @s[predicate=djzc444_pd:wearing_netherite] as @a[tag=pd_fb_shooter,limit=1] at @s run playsound minecraft:entity.arrow.hit_player player @s ~ ~ ~ 0.45 1.35
