# MG-206 重机枪 120 格高速曳光弹射线（1.0 格/步）
execute unless block ~ ~ ~ #djzc444_pd:ray_pass run return run particle minecraft:crit ~ ~ ~ 0.12 0.12 0.12 0.06 6 force
execute if score #hmg_steps djzc444_pd.calc matches ..118 run particle minecraft:dust{color:[1.0,0.82,0.25],scale:0.45} ~ ~ ~ 0 0 0 0 1 force

execute if entity @s[team=CT] positioned ~-0.45 ~-0.45 ~-0.45 as @e[dx=0.9,dy=0.9,dz=0.9,tag=!pd_hmg_shooter,tag=!pd_frv_cur,tag=!pd_frv_crew_cur,team=!CT,type=!#djzc444_pd:ray_ignore] unless entity @s[type=player,gamemode=spectator] unless score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id run tag @s add pd_hmg_hit
execute if entity @s[team=T] positioned ~-0.45 ~-0.45 ~-0.45 as @e[dx=0.9,dy=0.9,dz=0.9,tag=!pd_hmg_shooter,tag=!pd_frv_cur,tag=!pd_frv_crew_cur,team=!T,type=!#djzc444_pd:ray_ignore] unless entity @s[type=player,gamemode=spectator] unless score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id run tag @s add pd_hmg_hit
execute if entity @s[team=] positioned ~-0.45 ~-0.45 ~-0.45 as @e[dx=0.9,dy=0.9,dz=0.9,tag=!pd_hmg_shooter,tag=!pd_frv_cur,tag=!pd_frv_crew_cur,type=!#djzc444_pd:ray_ignore] unless entity @s[type=player,gamemode=spectator] unless score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id run tag @s add pd_hmg_hit

execute if entity @e[tag=pd_hmg_hit,distance=..4] run return run function djzc444_pd:stratagem/entries/frv_m102/hmg_hit

scoreboard players remove #hmg_steps djzc444_pd.calc 1
execute if score #hmg_steps djzc444_pd.calc matches 1.. positioned ^ ^ ^1.0 run function djzc444_pd:stratagem/entries/frv_m102/hmg_ray
