scoreboard objectives add djzc444_pd.dlc trigger
scoreboard objectives add djzc444_pd.ui trigger
scoreboard objectives add djzc444_pd.death minecraft.custom:minecraft.deaths
scoreboard objectives add djzc444_pd.rclick minecraft.used:minecraft.warped_fungus_on_a_stick
scoreboard objectives add djzc444_pd.armor dummy
scoreboard objectives add djzc444_pd.slot_r dummy
scoreboard objectives add djzc444_pd.slot_g dummy
scoreboard objectives add djzc444_pd.slot_b dummy
scoreboard objectives add djzc444_pd.slot_4 dummy
scoreboard objectives add djzc444_pd.pick_r dummy
scoreboard objectives add djzc444_pd.pick_g dummy
scoreboard objectives add djzc444_pd.pick_b dummy
scoreboard objectives add djzc444_pd.pick_4 dummy
scoreboard objectives add djzc444_pd.primary dummy
scoreboard objectives add djzc444_pd.pick_primary dummy
scoreboard objectives add djzc444_pd.secondary dummy
scoreboard objectives add djzc444_pd.pick_secondary dummy
scoreboard objectives add djzc444_pd.grenade dummy
scoreboard objectives add djzc444_pd.pick_grenade dummy
scoreboard objectives add djzc444_pd.preset_lock dummy
scoreboard objectives add djzc444_pd.scorch_mag dummy
scoreboard objectives add djzc444_pd.scorch_res dummy
scoreboard objectives add djzc444_pd.scorch_cd dummy
scoreboard objectives add djzc444_pd.scorch_rld dummy
scoreboard objectives add djzc444_pd.scorch_hold dummy
scoreboard objectives add djzc444_pd.scythe_heat dummy
scoreboard objectives add djzc444_pd.scythe_sinks dummy
scoreboard objectives add djzc444_pd.scythe_warm dummy
scoreboard objectives add djzc444_pd.scythe_hold dummy
scoreboard objectives add djzc444_pd.scythe_rld dummy
scoreboard objectives add djzc444_pd.scythe_tick dummy
scoreboard objectives add djzc444_pd.ult_mag dummy
scoreboard objectives add djzc444_pd.ult_res dummy
scoreboard objectives add djzc444_pd.ult_cd dummy
scoreboard objectives add djzc444_pd.peace_mag dummy
scoreboard objectives add djzc444_pd.peace_res dummy
scoreboard objectives add djzc444_pd.peace_cd dummy
scoreboard objectives add djzc444_pd.peace_burst dummy
scoreboard objectives add djzc444_pd.peace_rld dummy
scoreboard objectives add djzc444_pd.dag_heat dummy
scoreboard objectives add djzc444_pd.dag_sinks dummy
scoreboard objectives add djzc444_pd.dag_warm dummy
scoreboard objectives add djzc444_pd.dag_hold dummy
scoreboard objectives add djzc444_pd.dag_rld dummy
scoreboard objectives add djzc444_pd.dag_tick dummy
scoreboard objectives add djzc444_pd.g_timer dummy
scoreboard objectives add djzc444_pd.proj_vx dummy
scoreboard objectives add djzc444_pd.proj_vy dummy
scoreboard objectives add djzc444_pd.proj_vz dummy
scoreboard objectives add djzc444_pd.proj_age dummy
scoreboard objectives add djzc444_pd.parity dummy
scoreboard objectives add djzc444_pd.recoil_guard dummy
scoreboard objectives add djzc444_pd.lib_mags dummy
scoreboard objectives add djzc444_pd.lib_rld dummy
scoreboard objectives add djzc444_pd.lib_rpm dummy
scoreboard objectives add djzc444_pd.lib_hold dummy
scoreboard objectives add djzc444_pd.hp_pre_hit dummy
scoreboard objectives add djzc444_pd.hp_post_hit dummy
scoreboard objectives add djzc444_pd.cd_r dummy
scoreboard objectives add djzc444_pd.cd_g dummy
scoreboard objectives add djzc444_pd.cd_b dummy
scoreboard objectives add djzc444_pd.uses_r dummy
scoreboard objectives add djzc444_pd.lib_ammo dummy
scoreboard objectives add djzc444_pd.lib_cd dummy
scoreboard objectives add djzc444_pd.lib_burst dummy
scoreboard objectives add djzc444_pd.dive_cd dummy
scoreboard objectives add djzc444_pd.amr_ammo dummy
scoreboard objectives add djzc444_pd.amr_cd dummy
scoreboard objectives add djzc444_pd.drop_invul dummy
scoreboard objectives add djzc444_pd.uid dummy
scoreboard objectives add djzc444_pd.seq_len dummy
scoreboard objectives add djzc444_pd.seq_code dummy
scoreboard objectives add djzc444_pd.in_lock dummy
scoreboard objectives add djzc444_pd.flow_prev dummy
scoreboard objectives add djzc444_pd.tick20 dummy
scoreboard objectives add djzc444_pd.hp_prev dummy
scoreboard objectives add djzc444_pd.hp_max dummy
scoreboard players add #enabled djzc444_pd.dlc 0
scoreboard players add #next_uid djzc444_pd.uid 0
scoreboard players add #clock djzc444_pd.tick20 0
tellraw @a [{text:"▌ 极地潜兵  ",color:"gold"},{text:"1.0.7.2-1222-Alpha2.1 已加载 · 已适配冬季战场 v1.0.7.2-191Simulation（扩展模式下生效）",color:"yellow"}]
execute as @a[tag=!pd_no_prompt] run function djzc444_pd:dlc/menu
function djzc444_pd:stratagem/load
function djzc444_pd:pve/load
function djzc444_pd:advancement/init
function djzc444_pd:api/register
