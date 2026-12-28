scoreboard players add #wave djzc444_pd.pve 1
scoreboard players operation #wave_rem djzc444_pd.pve = #duration djzc444_pd.pve
scoreboard players set #wave_state djzc444_pd.pve 1
scoreboard players set #spawn_cd djzc444_pd.pve 1
execute as @a at @s run playsound minecraft:event.raid.horn master @s ~ ~ ~ 0.6 0.85
