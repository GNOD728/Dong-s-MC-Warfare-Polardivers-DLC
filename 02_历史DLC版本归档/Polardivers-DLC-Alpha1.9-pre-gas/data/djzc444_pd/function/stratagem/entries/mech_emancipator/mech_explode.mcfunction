# 机甲主体被摧毁：殉爆特效 + 清理该机甲全部 3D 模型、残余四肢受击体与交互体。
summon minecraft:firework_rocket ~ ~-1 ~ {LifeTime:0,FireworksItem:{id:"minecraft:firework_rocket",count:1,components:{"minecraft:fireworks":{flight_duration:0,explosions:[{shape:"large_ball",colors:[I;16711680,16755200,16776960],fade_colors:[I;3355443],has_trail:1b,has_twinkle:1b}]}}}}
particle minecraft:explosion_emitter ~ ~-1 ~ 1.0 0.8 1.0 0 2 force
particle minecraft:flame ~ ~-1 ~ 2.0 1.2 2.0 0.08 60 force
playsound minecraft:entity.generic.explode master @a[distance=..64] ~ ~ ~ 1.3 0.65

execute as @e[type=!#djzc444_pd:ray_ignore,distance=..4.5] unless entity @s[type=player,gamemode=spectator] run damage @s 25 minecraft:explosion

execute as @e[type=block_display,tag=pd_mech_part] if score @s djzc444_pd.mech_id = #chk_mid djzc444_pd.mech_id run kill @s
execute as @e[type=villager,tag=pd_mech_hb] if score @s djzc444_pd.mech_id = #chk_mid djzc444_pd.mech_id run kill @s
execute as @e[type=armor_stand,tag=pd_mech_lock] if score @s djzc444_pd.mech_id = #chk_mid djzc444_pd.mech_id run kill @s
kill @s
