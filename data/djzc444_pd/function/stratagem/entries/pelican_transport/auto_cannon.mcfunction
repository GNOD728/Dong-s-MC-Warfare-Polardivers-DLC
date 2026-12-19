# 鹈鹕-1 机鼻自动机炮（发射与 AC-8 穿甲高爆模式完全相同的 pd_ac_proj 弹体）
# 备弹 75 发（Debug 无限）；索敌半径 35m（就近）；射速：1.5s 内打 3 发（间隔 10 tick），停 1.2s（24 tick），循环。
# 无人驾驶时为中立单位，不主动开火
execute unless entity @s[tag=pd_has_pilot] run return 0
execute if score @s djzc444_pd.m_cdr matches 1.. run return 0
execute if score @s djzc444_pd.m_ar matches ..0 run return 0

tag @e[tag=pd_pel_cand] remove pd_pel_cand
tag @e[tag=pd_pel_target] remove pd_pel_target
execute if score @s djzc444_pd.team matches 1 at @s run tag @e[type=player,team=T,gamemode=!spectator,distance=..35] add pd_pel_cand
execute if score @s djzc444_pd.team matches 2 at @s run tag @e[type=player,team=CT,gamemode=!spectator,distance=..35] add pd_pel_cand
execute if score @s djzc444_pd.team matches 1 at @s run tag @e[type=#djzc444_pd:sentry_hostile,distance=..35,team=!CT] add pd_pel_cand
execute if score @s djzc444_pd.team matches 2 at @s run tag @e[type=#djzc444_pd:sentry_hostile,distance=..35,team=!T] add pd_pel_cand
execute unless score @s djzc444_pd.team matches 1..2 at @s run tag @e[type=#djzc444_pd:sentry_hostile,distance=..35] add pd_pel_cand
execute at @s run tag @e[tag=pd_pel_cand,distance=..35,sort=nearest,limit=1] add pd_pel_target
tag @e[tag=pd_pel_cand] remove pd_pel_cand
execute unless entity @e[tag=pd_pel_target] run return 0

# 机鼻炮塔转向目标
execute rotated ~ 0 positioned ^ ^0.15 ^1.85 as @e[type=block_display,tag=pd_pelican_turret] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id at @s run tp @s ~ ~ ~ facing entity @e[tag=pd_pel_target,limit=1] eyes

# 扣弹与 3 连发节奏控制（m_al = 0,1 -> 10 tick 间隔；m_al = 2 -> 24 tick 停顿并归零）
execute unless score debug djzc.option matches 1 run scoreboard players remove @s djzc444_pd.m_ar 1
scoreboard players add @s djzc444_pd.m_al 1
execute if score @s djzc444_pd.m_al matches ..2 run scoreboard players set @s djzc444_pd.m_cdr 10
execute if score @s djzc444_pd.m_al matches 3.. run scoreboard players set @s djzc444_pd.m_cdr 24
execute if score @s djzc444_pd.m_al matches 3.. run scoreboard players set @s djzc444_pd.m_al 0

# 从机鼻前方 6.8 格处生成 AC-8 APHET 弹体（ac_mode = 0，避免自碰机头中继箱）
kill @e[tag=pd_ac_proj_new]
execute rotated ~ 0 positioned ^ ^0.15 ^1.85 facing entity @e[tag=pd_pel_target,limit=1] eyes positioned ^ ^ ^3.0 run summon minecraft:marker ~ ~ ~ {Tags:["pd_ac_proj","pd_ac_proj_new"]}
execute rotated ~ 0 positioned ^ ^0.15 ^1.85 facing entity @e[tag=pd_pel_target,limit=1] eyes positioned ^ ^ ^3.0 run tp @e[type=marker,tag=pd_ac_proj_new,limit=1] ~ ~ ~ ~ ~
scoreboard players operation @e[type=marker,tag=pd_ac_proj_new,limit=1] djzc444_pd.owner = @s djzc444_pd.owner
scoreboard players set @e[type=marker,tag=pd_ac_proj_new,limit=1] djzc444_pd.ac_mode 2
scoreboard players set @e[type=marker,tag=pd_ac_proj_new,limit=1] djzc444_pd.life 36
tag @e[type=marker,tag=pd_ac_proj_new] remove pd_ac_proj_new

execute rotated ~ 0 run particle minecraft:flame ^ ^0.15 ^3.6 0.14 0.14 0.14 0.05 8 force
execute rotated ~ 0 run particle minecraft:smoke ^ ^0.15 ^3.6 0.16 0.16 0.16 0.03 6 force
playsound minecraft:entity.firework_rocket.launch master @a[distance=..64] ~ ~ ~ 1.05 0.65
playsound minecraft:entity.generic.explode master @a[distance=..48] ~ ~ ~ 0.45 1.35
tag @e[tag=pd_pel_target] remove pd_pel_target