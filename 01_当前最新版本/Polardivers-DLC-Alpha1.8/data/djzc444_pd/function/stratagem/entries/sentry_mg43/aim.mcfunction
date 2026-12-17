# 哨戒机枪瞄准：把 32 格内的目标方向换算成约 2.4 格/tick 的高速无重力直射箭矢 Motion。
# 参数来自当前 target 标签；执行者为哨戒装甲架。

execute store result score #tx djzc444_pd.calc run data get entity @e[tag=pd_sentry_target,limit=1] Pos[0] 100
execute store result score #ty djzc444_pd.calc run data get entity @e[tag=pd_sentry_target,limit=1] Pos[1] 100
execute store result score #tz djzc444_pd.calc run data get entity @e[tag=pd_sentry_target,limit=1] Pos[2] 100
execute store result score #sx djzc444_pd.calc run data get entity @s Pos[0] 100
execute store result score #sy djzc444_pd.calc run data get entity @s Pos[1] 100
execute store result score #sz djzc444_pd.calc run data get entity @s Pos[2] 100

# 瞄准目标胸/眼部（+1.20），从枪口高度（+1.50）直射出膛。
scoreboard players add #ty djzc444_pd.calc 120
scoreboard players add #sy djzc444_pd.calc 150

scoreboard players operation #dx djzc444_pd.calc = #tx djzc444_pd.calc
scoreboard players operation #dx djzc444_pd.calc -= #sx djzc444_pd.calc
scoreboard players operation #dy djzc444_pd.calc = #ty djzc444_pd.calc
scoreboard players operation #dy djzc444_pd.calc -= #sy djzc444_pd.calc
scoreboard players operation #dz djzc444_pd.calc = #tz djzc444_pd.calc
scoreboard players operation #dz djzc444_pd.calc -= #sz djzc444_pd.calc

# 三维切比雪夫范数 max(|dx|,|dy|,|dz|) 归一化，兼容高低差直射目标。
scoreboard players operation #ax djzc444_pd.calc = #dx djzc444_pd.calc
execute if score #ax djzc444_pd.calc matches ..-1 run scoreboard players operation #ax djzc444_pd.calc *= #neg1 djzc444_pd.const
scoreboard players operation #ay djzc444_pd.calc = #dy djzc444_pd.calc
execute if score #ay djzc444_pd.calc matches ..-1 run scoreboard players operation #ay djzc444_pd.calc *= #neg1 djzc444_pd.const
scoreboard players operation #az djzc444_pd.calc = #dz djzc444_pd.calc
execute if score #az djzc444_pd.calc matches ..-1 run scoreboard players operation #az djzc444_pd.calc *= #neg1 djzc444_pd.const
scoreboard players operation #mag djzc444_pd.calc = #ax djzc444_pd.calc
execute if score #ay djzc444_pd.calc > #mag djzc444_pd.calc run scoreboard players operation #mag djzc444_pd.calc = #ay djzc444_pd.calc
execute if score #az djzc444_pd.calc > #mag djzc444_pd.calc run scoreboard players operation #mag djzc444_pd.calc = #az djzc444_pd.calc
execute if score #mag djzc444_pd.calc matches ..100 run scoreboard players set #mag djzc444_pd.calc 100

# Motion = 2.4 * 分量 / mag（高速直线射击）。
scoreboard players operation #mx djzc444_pd.calc = #dx djzc444_pd.calc
scoreboard players operation #mx djzc444_pd.calc *= #2400 djzc444_pd.const
scoreboard players operation #mx djzc444_pd.calc /= #mag djzc444_pd.calc
scoreboard players operation #my djzc444_pd.calc = #dy djzc444_pd.calc
scoreboard players operation #my djzc444_pd.calc *= #2400 djzc444_pd.const
scoreboard players operation #my djzc444_pd.calc /= #mag djzc444_pd.calc
scoreboard players operation #mz djzc444_pd.calc = #dz djzc444_pd.calc
scoreboard players operation #mz djzc444_pd.calc *= #2400 djzc444_pd.const
scoreboard players operation #mz djzc444_pd.calc /= #mag djzc444_pd.calc

# 从枪口前方 1.5 格直射出膛，NoGravity:1b 保证完全直线弹道，75 tick（射程 180 格）后自动清理。
kill @e[tag=pd_sentry_arrow_new]
execute at @s anchored eyes positioned ^ ^ ^1.5 run summon minecraft:arrow ~ ~ ~ {Tags:["pd_sentry_arrow","pd_sentry_arrow_new"],NoGravity:1b,damage:12.0d,pickup:0b,crit:1b,Motion:[0.0d,0.0d,0.0d]}
scoreboard players set @e[tag=pd_sentry_arrow_new,limit=1] djzc444_pd.life 75
execute store result entity @e[tag=pd_sentry_arrow_new,limit=1] Motion[0] double 0.001 run scoreboard players get #mx djzc444_pd.calc
execute store result entity @e[tag=pd_sentry_arrow_new,limit=1] Motion[1] double 0.001 run scoreboard players get #my djzc444_pd.calc
execute store result entity @e[tag=pd_sentry_arrow_new,limit=1] Motion[2] double 0.001 run scoreboard players get #mz djzc444_pd.calc
tag @e[tag=pd_sentry_arrow_new] remove pd_sentry_arrow_new
