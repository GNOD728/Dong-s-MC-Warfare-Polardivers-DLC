scoreboard objectives add djzc444_pd.dlc trigger
scoreboard objectives add djzc444_pd.ui trigger
scoreboard objectives add djzc444_pd.death minecraft.custom:minecraft.deaths
scoreboard objectives add djzc444_pd.rclick minecraft.used:minecraft.warped_fungus_on_a_stick
scoreboard objectives add djzc444_pd.armor dummy
scoreboard objectives add djzc444_pd.slot_r dummy
scoreboard objectives add djzc444_pd.slot_g dummy
scoreboard objectives add djzc444_pd.slot_b dummy
scoreboard objectives add djzc444_pd.cd_r dummy
scoreboard objectives add djzc444_pd.cd_g dummy
scoreboard objectives add djzc444_pd.cd_b dummy
scoreboard objectives add djzc444_pd.uses_r dummy
scoreboard objectives add djzc444_pd.lib_ammo dummy
scoreboard objectives add djzc444_pd.lib_cd dummy
scoreboard objectives add djzc444_pd.lib_burst dummy
scoreboard objectives add djzc444_pd.drop_invul dummy
scoreboard objectives add djzc444_pd.uid dummy
scoreboard objectives add djzc444_pd.seq_len dummy
scoreboard objectives add djzc444_pd.seq_code dummy
scoreboard objectives add djzc444_pd.in_lock dummy
scoreboard objectives add djzc444_pd.flow_prev dummy
scoreboard objectives add djzc444_pd.tick20 dummy
scoreboard players add #enabled djzc444_pd.dlc 0
scoreboard players add #next_uid djzc444_pd.uid 0
scoreboard players add #clock djzc444_pd.tick20 0
tellraw @a [{text:"▌ 极地潜兵  ",color:"gold"},{text:"Alpha 1.3 已加载 · /function djzc444_pd:dlc/menu",color:"yellow"}]
execute as @a run function djzc444_pd:dlc/menu
function djzc444_pd:stratagem/load
