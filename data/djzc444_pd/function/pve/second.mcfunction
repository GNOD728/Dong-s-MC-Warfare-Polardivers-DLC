execute unless score #enabled djzc444_pd.pve matches 1 run return 0
execute unless score #running djzc444_pd.pve matches 1 run return 0
execute unless score game djzc.gameflow matches 1 run return 0
execute store result score #wave_alive djzc444_pd.pve if entity @e[tag=pd_pve_mob]
execute if score #wave_state djzc444_pd.pve matches 1 if score #wave_rem djzc444_pd.pve matches ..0 if score #rest djzc444_pd.pve matches 0 run function djzc444_pd:pve/next_wave
execute if score #wave_state djzc444_pd.pve matches 2 run scoreboard players remove #interm djzc444_pd.pve 1
execute if score #wave_state djzc444_pd.pve matches 2 if score #interm djzc444_pd.pve matches ..0 run function djzc444_pd:pve/next_wave
execute if score #wave_state djzc444_pd.pve matches 1 run scoreboard players remove #spawn_cd djzc444_pd.pve 1
execute if score #wave_state djzc444_pd.pve matches 1 if score #spawn_cd djzc444_pd.pve matches ..0 if score #wave_rem djzc444_pd.pve matches 1.. run function djzc444_pd:pve/reinforce
execute if score #wave_state djzc444_pd.pve matches 1 run scoreboard players remove #wave_rem djzc444_pd.pve 1
execute if score #wave_state djzc444_pd.pve matches 1 if score #wave_rem djzc444_pd.pve matches ..0 if score #rest djzc444_pd.pve matches 1.. run function djzc444_pd:pve/rest
function djzc444_pd:pve/ai_steer
function djzc444_pd:pve/bossbar_refresh

kill @e[type=arrow,tag=pd_pve_projectile,nbt={inGround:1b}]
