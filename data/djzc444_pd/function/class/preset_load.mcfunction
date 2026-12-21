function djzc444_pd:class/preset_load_macro with storage djzc444_pd:ui preset_ctx
execute unless data storage djzc444_pd:ui loaded_preset run return run tellraw @s {text:"▌ 该预设槽为空！请先「解锁预设」并配置后点击预设槽保存。",color:"red"}

execute store result score #preset_armor djzc444_pd.calc run data get storage djzc444_pd:ui loaded_preset.armor
tag @s remove pd_pick_light
tag @s remove pd_pick_medium
tag @s remove pd_pick_heavy
execute if score #preset_armor djzc444_pd.calc matches 1 run tag @s add pd_pick_light
execute if score #preset_armor djzc444_pd.calc matches 2 run tag @s add pd_pick_medium
execute if score #preset_armor djzc444_pd.calc matches 3 run tag @s add pd_pick_heavy

execute store result score @s djzc444_pd.pick_primary run data get storage djzc444_pd:ui loaded_preset.primary
execute store result score @s djzc444_pd.pick_secondary run data get storage djzc444_pd:ui loaded_preset.secondary
execute store result score @s djzc444_pd.pick_grenade run data get storage djzc444_pd:ui loaded_preset.grenade
execute store result score @s djzc444_pd.pick_r run data get storage djzc444_pd:ui loaded_preset.r
execute store result score @s djzc444_pd.pick_g run data get storage djzc444_pd:ui loaded_preset.g
execute store result score @s djzc444_pd.pick_b run data get storage djzc444_pd:ui loaded_preset.b
execute store result score @s djzc444_pd.pick_4 run data get storage djzc444_pd:ui loaded_preset.f
tellraw @s {text:"▌ 已读取预设整备配置！",color:"aqua"}
