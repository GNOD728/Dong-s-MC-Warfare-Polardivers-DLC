# 在当前执行位置前方 4 格生成基础假人（支持偏移排布）
kill @e[type=husk,tag=pd_dummy_new]
execute rotated ~ 0 positioned ^ ^ ^4 run summon minecraft:husk ~ ~ ~ {Tags:["pd_dummy","pd_dummy_new"],NoAI:1b,PersistenceRequired:1b,Silent:1b,IsBaby:0b,CanPickUpLoot:0b,DeathLootTable:"minecraft:empty",CustomNameVisible:1b,attributes:[{id:"minecraft:max_health",base:200.0d},{id:"minecraft:knockback_resistance",base:1.0d}],Health:200.0f}

scoreboard players operation @e[type=husk,tag=pd_dummy_new,limit=1] djzc444_pd.owner = @s djzc444_pd.uid
scoreboard players set @e[type=husk,tag=pd_dummy_new,limit=1] djzc444_pd.hp_max 200
scoreboard players set @e[type=husk,tag=pd_dummy_new,limit=1] djzc444_pd.hp_prev 2000

execute if entity @s[team=CT] run team join T @e[type=husk,tag=pd_dummy_new,limit=1]
execute if entity @s[team=T] run team join CT @e[type=husk,tag=pd_dummy_new,limit=1]
execute if entity @s[team=] run team leave @e[type=husk,tag=pd_dummy_new,limit=1]

execute as @e[type=husk,tag=pd_dummy_new,limit=1] at @s run tp @s ~ ~ ~ facing entity @p eyes
playsound minecraft:entity.armor_stand.place master @s ~ ~ ~ 0.9 1.1
