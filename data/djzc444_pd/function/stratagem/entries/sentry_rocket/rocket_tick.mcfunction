# 火箭哨戒炮弹药每 tick 追踪：跟随同 pid 烟花火箭；撞击消失或近炸 2.5 格内敌方目标时引爆造成 30 点爆炸伤害。
scoreboard players operation #pd_cur djzc444_pd.pid = @s djzc444_pd.pid
tag @e[tag=pd_live] remove pd_live
execute as @e[type=firework_rocket,tag=pd_rs_rocket] if score @s djzc444_pd.pid = #pd_cur djzc444_pd.pid run tag @s add pd_live

execute if entity @e[tag=pd_live] at @e[tag=pd_live,limit=1] run tp @s ~ ~ ~
execute if entity @e[tag=pd_live] at @s run particle minecraft:flame ~ ~ ~ 0.05 0.05 0.05 0.01 2 force

# 近炸判定：距敌方阵营玩家或敌对生物 2.5 格以内立刻引爆
tag @s remove pd_rs_boom
execute unless entity @e[tag=pd_live] run tag @s add pd_rs_boom
execute if score @s djzc444_pd.team matches 1 at @s if entity @e[type=player,team=T,gamemode=!spectator,distance=..2.5] run tag @s add pd_rs_boom
execute if score @s djzc444_pd.team matches 2 at @s if entity @e[type=player,team=CT,gamemode=!spectator,distance=..2.5] run tag @s add pd_rs_boom
execute at @s if entity @e[type=#djzc444_pd:sentry_hostile,distance=..2.5] run tag @s add pd_rs_boom
scoreboard players remove @s djzc444_pd.fuse 1
execute if score @s djzc444_pd.fuse matches ..0 run tag @s add pd_rs_boom

execute unless entity @s[tag=pd_rs_boom] run return 0

kill @e[tag=pd_live]
execute at @s run summon minecraft:firework_rocket ~ ~0.4 ~ {LifeTime:0,FireworksItem:{id:"minecraft:firework_rocket",count:1,components:{"minecraft:fireworks":{flight_duration:0,explosions:[{shape:"small_ball",colors:[I;16724736,16755200,16776960],fade_colors:[I;16711680],has_trail:1b}]}}}}
execute at @s run particle minecraft:explosion ~ ~0.4 ~ 0.4 0.4 0.4 0 2 force
execute at @s run playsound minecraft:entity.firework_rocket.blast master @a[distance=..48] ~ ~ ~ 1.0 0.9

data modify storage djzc444_pd:stratagem combat set value {owner:0}
execute store result storage djzc444_pd:stratagem combat.owner int 1 run scoreboard players get @s djzc444_pd.owner
execute at @s run function djzc444_pd:stratagem/entries/sentry_rocket/blast with storage djzc444_pd:stratagem combat
kill @s
