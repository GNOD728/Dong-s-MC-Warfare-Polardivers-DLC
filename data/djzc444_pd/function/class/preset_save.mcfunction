data modify storage djzc444_pd:ui preset_ctx.armor set value 2
execute if entity @s[tag=pd_pick_light] run data modify storage djzc444_pd:ui preset_ctx.armor set value 1
execute if entity @s[tag=pd_pick_heavy] run data modify storage djzc444_pd:ui preset_ctx.armor set value 3
execute store result storage djzc444_pd:ui preset_ctx.primary int 1 run scoreboard players get @s djzc444_pd.pick_primary
execute store result storage djzc444_pd:ui preset_ctx.secondary int 1 run scoreboard players get @s djzc444_pd.pick_secondary
execute store result storage djzc444_pd:ui preset_ctx.grenade int 1 run scoreboard players get @s djzc444_pd.pick_grenade
execute store result storage djzc444_pd:ui preset_ctx.r int 1 run scoreboard players get @s djzc444_pd.pick_r
execute store result storage djzc444_pd:ui preset_ctx.g int 1 run scoreboard players get @s djzc444_pd.pick_g
execute store result storage djzc444_pd:ui preset_ctx.b int 1 run scoreboard players get @s djzc444_pd.pick_b
execute store result storage djzc444_pd:ui preset_ctx.f int 1 run scoreboard players get @s djzc444_pd.pick_4
function djzc444_pd:class/preset_save_macro with storage djzc444_pd:ui preset_ctx
