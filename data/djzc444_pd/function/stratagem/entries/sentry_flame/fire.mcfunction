# 火焰哨戒炮每 2 tick 喷射（18 格内最近敌方单位；每步 1.0 格 × 18 步，5 点火焰伤 + 点燃 3s）
tag @e[tag=pd_fs_cand] remove pd_fs_cand
tag @e[tag=pd_fs_target] remove pd_fs_target
execute if score @s djzc444_pd.team matches 1 at @s run tag @e[type=player,team=T,gamemode=!spectator,distance=..18] add pd_fs_cand
execute if score @s djzc444_pd.team matches 2 at @s run tag @e[type=player,team=CT,gamemode=!spectator,distance=..18] add pd_fs_cand
execute if score @s djzc444_pd.team matches 1 at @s run tag @e[type=#djzc444_pd:sentry_hostile,distance=..18,team=!CT] add pd_fs_cand
execute if score @s djzc444_pd.team matches 2 at @s run tag @e[type=#djzc444_pd:sentry_hostile,distance=..18,team=!T] add pd_fs_cand
execute unless score @s djzc444_pd.team matches 1..2 at @s run tag @e[type=#djzc444_pd:sentry_hostile,distance=..18] add pd_fs_cand
execute at @s run tag @e[tag=pd_fs_cand,distance=..18,sort=nearest,limit=1] add pd_fs_target
tag @e[tag=pd_fs_cand] remove pd_fs_cand
execute unless entity @e[tag=pd_fs_target] run return 0

scoreboard players operation #cur_sid djzc444_pd.sentry_id = @s djzc444_pd.sentry_id
execute at @s run tp @s ~ ~ ~ facing entity @e[tag=pd_fs_target,limit=1] eyes
execute at @s as @e[type=armor_stand,tag=pd_sentry_visual] if score @s djzc444_pd.sentry_id = #cur_sid djzc444_pd.sentry_id run tp @s ~ ~ ~ facing entity @e[tag=pd_fs_target,limit=1] eyes

kill @e[tag=pd_fs_jet]
execute at @s positioned ~ ~1.35 ~ facing entity @e[tag=pd_fs_target,limit=1] eyes run summon minecraft:marker ~ ~ ~ {Tags:["pd_fs_jet"]}
execute at @s positioned ~ ~1.35 ~ facing entity @e[tag=pd_fs_target,limit=1] eyes run tp @e[type=marker,tag=pd_fs_jet,limit=1] ~ ~ ~ ~ ~
scoreboard players operation @e[type=marker,tag=pd_fs_jet,limit=1] djzc444_pd.owner = @s djzc444_pd.owner
scoreboard players set @e[type=marker,tag=pd_fs_jet,limit=1] djzc444_pd.life 18
execute as @e[type=marker,tag=pd_fs_jet,limit=1] at @s run function djzc444_pd:stratagem/entries/sentry_flame/jet_step
kill @e[type=marker,tag=pd_fs_jet]
playsound minecraft:item.firecharge.use master @a[distance=..32] ~ ~1.2 ~ 0.65 0.9
tag @e[tag=pd_fs_target] remove pd_fs_target
