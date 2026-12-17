function djzc444_pd:stratagem/cleanup
kill @e[type=husk,tag=pd_dummy]
tag @a remove pd_dropping
execute as @a run attribute @s minecraft:fall_damage_multiplier base set 1.0
execute as @a run attribute @s minecraft:jump_strength base set 0.42
tag @a remove pd_editing
tag @a remove pd_dive_locked
scoreboard players reset * djzc444_pd.ui
scoreboard players reset * djzc444_pd.drop_invul
scoreboard players reset * djzc444_pd.seq_len
scoreboard players reset * djzc444_pd.seq_code
scoreboard players reset * djzc444_pd.in_lock
scoreboard players reset * djzc444_pd.rclick
scoreboard players set #clock djzc444_pd.tick20 0
execute if score game djzc.gameflow matches 0 as @a[tag=pd_diver] run function djzc444_pd:class/leave
