# 孤儿清理：主体 horse 死亡后自动触发殉爆（50 伤）并清理全套部件
scoreboard players operation #chk_mid djzc444_pd.mech_id = @s djzc444_pd.mech_id
scoreboard players set #found djzc444_pd.calc 0
execute as @e[type=minecraft:happy_ghast,tag=pd_pelican_fly] if score @s djzc444_pd.mech_id = #chk_mid djzc444_pd.mech_id run scoreboard players set #found djzc444_pd.calc 1
execute if score #found djzc444_pd.calc matches 0 positioned ~ ~-8.0 ~ run function djzc444_pd:stratagem/entries/pelican_transport/pelican_explode
execute if score #found djzc444_pd.calc matches 0 run kill @s