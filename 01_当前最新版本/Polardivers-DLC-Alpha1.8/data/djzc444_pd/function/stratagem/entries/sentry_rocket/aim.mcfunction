# 火箭哨戒炮瞄准与发射：发射带轻微随机散布的高速烟花火箭（ShotAtAngle:1b），并挂载独立追踪 marker。
execute store result score #tx djzc444_pd.calc run data get entity @e[tag=pd_sentry_target,limit=1] Pos[0] 100
execute store result score #ty djzc444_pd.calc run data get entity @e[tag=pd_sentry_target,limit=1] Pos[1] 100
execute store result score #tz djzc444_pd.calc run data get entity @e[tag=pd_sentry_target,limit=1] Pos[2] 100
execute store result score #sx djzc444_pd.calc run data get entity @s Pos[0] 100
execute store result score #sy djzc444_pd.calc run data get entity @s Pos[1] 100
execute store result score #sz djzc444_pd.calc run data get entity @s Pos[2] 100

scoreboard players add #ty djzc444_pd.calc 110
scoreboard players add #sy djzc444_pd.calc 165

scoreboard players operation #dx djzc444_pd.calc = #tx djzc444_pd.calc
scoreboard players operation #dx djzc444_pd.calc -= #sx djzc444_pd.calc
scoreboard players operation #dy djzc444_pd.calc = #ty djzc444_pd.calc
scoreboard players operation #dy djzc444_pd.calc -= #sy djzc444_pd.calc
scoreboard players operation #dz djzc444_pd.calc = #tz djzc444_pd.calc
scoreboard players operation #dz djzc444_pd.calc -= #sz djzc444_pd.calc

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

# 基础速度 1.5 格/tick + 轻微随机散布（±0.12），不要求特别准
scoreboard players operation #mx djzc444_pd.calc = #dx djzc444_pd.calc
scoreboard players operation #mx djzc444_pd.calc *= #1000 djzc444_pd.const
scoreboard players operation #mx djzc444_pd.calc /= #mag djzc444_pd.calc
execute store result score #rnd djzc444_pd.calc run random value -120..120
scoreboard players operation #mx djzc444_pd.calc += #rnd djzc444_pd.calc

scoreboard players operation #my djzc444_pd.calc = #dy djzc444_pd.calc
scoreboard players operation #my djzc444_pd.calc *= #1000 djzc444_pd.const
scoreboard players operation #my djzc444_pd.calc /= #mag djzc444_pd.calc
execute store result score #rnd djzc444_pd.calc run random value -80..80
scoreboard players operation #my djzc444_pd.calc += #rnd djzc444_pd.calc

scoreboard players operation #mz djzc444_pd.calc = #dz djzc444_pd.calc
scoreboard players operation #mz djzc444_pd.calc *= #1000 djzc444_pd.const
scoreboard players operation #mz djzc444_pd.calc /= #mag djzc444_pd.calc
execute store result score #rnd djzc444_pd.calc run random value -120..120
scoreboard players operation #mz djzc444_pd.calc += #rnd djzc444_pd.calc

scoreboard players add #next_pid djzc444_pd.pid 1
kill @e[tag=pd_rs_rocket_new]
kill @e[tag=pd_rs_proj_new]
execute at @s anchored eyes positioned ^ ^0.15 ^1.6 run summon minecraft:firework_rocket ~ ~ ~ {Tags:["pd_rs_rocket","pd_rs_rocket_new"],ShotAtAngle:1b,LifeTime:95,FireworksItem:{id:"minecraft:firework_rocket",count:1,components:{"minecraft:fireworks":{flight_duration:2,explosions:[{shape:"small_ball",colors:[I;16724736,16776960],has_trail:1b}]}}}}
execute store result entity @e[tag=pd_rs_rocket_new,limit=1] Motion[0] double 0.0018 run scoreboard players get #mx djzc444_pd.calc
execute store result entity @e[tag=pd_rs_rocket_new,limit=1] Motion[1] double 0.0018 run scoreboard players get #my djzc444_pd.calc
execute store result entity @e[tag=pd_rs_rocket_new,limit=1] Motion[2] double 0.0018 run scoreboard players get #mz djzc444_pd.calc
scoreboard players operation @e[tag=pd_rs_rocket_new,limit=1] djzc444_pd.pid = #next_pid djzc444_pd.pid

execute at @e[tag=pd_rs_rocket_new,limit=1] run summon minecraft:marker ~ ~ ~ {Tags:["pd_rs_proj","pd_rs_proj_new"]}
scoreboard players operation @e[tag=pd_rs_proj_new,limit=1] djzc444_pd.pid = #next_pid djzc444_pd.pid
scoreboard players operation @e[tag=pd_rs_proj_new,limit=1] djzc444_pd.owner = @s djzc444_pd.owner
scoreboard players operation @e[tag=pd_rs_proj_new,limit=1] djzc444_pd.team = @s djzc444_pd.team
scoreboard players set @e[tag=pd_rs_proj_new,limit=1] djzc444_pd.fuse 100

tag @e[tag=pd_rs_rocket_new] remove pd_rs_rocket_new
tag @e[tag=pd_rs_proj_new] remove pd_rs_proj_new
