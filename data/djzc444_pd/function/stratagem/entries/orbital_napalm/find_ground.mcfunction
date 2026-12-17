# 探针从 y+25 逐格向下扫描，遇到非可穿透方块（真实地面/屋顶）或满 45 格即停止，在斜上方 (~-6 ~32 ~-4) 召唤斜坠炮弹。
execute if score @s djzc444_pd.life matches 1.. if block ~ ~-1 ~ #djzc444_pd:ray_pass run return run function djzc444_pd:stratagem/entries/orbital_napalm/step_probe

kill @e[tag=pd_napalm_shell_new]
summon minecraft:marker ~-6 ~32 ~-4 {Tags:["pd_napalm_shell","pd_napalm_shell_new"]}
scoreboard players operation @e[type=marker,tag=pd_napalm_shell_new,limit=1] djzc444_pd.owner = @s djzc444_pd.owner
scoreboard players set @e[type=marker,tag=pd_napalm_shell_new,limit=1] djzc444_pd.fuse 8
tag @e[tag=pd_napalm_shell_new] remove pd_napalm_shell_new

playsound minecraft:entity.firework_rocket.launch master @a[distance=..72] ~-6 ~20 ~-4 0.7 0.55
kill @s
