execute if score @s djzc444_pd.life matches 1.. if block ~ ~-1 ~ #djzc444_pd:ray_pass run return run function djzc444_pd:stratagem/entries/gas_mines/step_probe

# 找到真实地面：生成毒气地雷锚点 + GPT-6.3-Astra 精细地雷模型 + 1 HP 隐身史莱姆受击体（一切原版/解放者/爆炸攻击皆可提前引爆！）
scoreboard players add #next_pid djzc444_pd.pid 1
kill @e[tag=pd_gas_mine_new]
summon minecraft:marker ~ ~ ~ {Tags:["pd_gas_mine","pd_gas_mine_new"]}
scoreboard players operation @e[type=marker,tag=pd_gas_mine_new,limit=1] djzc444_pd.pid = #next_pid djzc444_pd.pid
scoreboard players operation @e[type=marker,tag=pd_gas_mine_new,limit=1] djzc444_pd.owner = @s djzc444_pd.owner
scoreboard players set @e[type=marker,tag=pd_gas_mine_new,limit=1] djzc444_pd.fuse 30
scoreboard players set @e[type=marker,tag=pd_gas_mine_new,limit=1] djzc444_pd.life 2400

kill @e[tag=pd_gm_vis_new]
function djzc444_pd:stratagem/entries/gas_mines/mine_vis_spawn
scoreboard players operation @e[type=block_display,tag=pd_gm_vis_new] djzc444_pd.pid = #next_pid djzc444_pd.pid
tag @e[type=block_display,tag=pd_gm_vis_new] remove pd_gm_vis_new

kill @e[tag=pd_gm_hb_new]
summon minecraft:slime ~ ~ ~ {Tags:["pd_gm_hb","pd_gm_hb_new"],Size:0,NoAI:1b,Silent:1b,PersistenceRequired:1b,DeathLootTable:"minecraft:empty",active_effects:[{id:"minecraft:invisibility",duration:-1,amplifier:0b,show_particles:0b,show_icon:0b}],attributes:[{id:"minecraft:max_health",base:1.0d},{id:"minecraft:knockback_resistance",base:1.0d}],Health:1.0f}
scoreboard players operation @e[type=slime,tag=pd_gm_hb_new,limit=1] djzc444_pd.pid = #next_pid djzc444_pd.pid
team join pd_mech_nocol @e[type=slime,tag=pd_gm_hb_new,limit=1]
tag @e[type=slime,tag=pd_gm_hb_new] remove pd_gm_hb_new

tag @e[type=marker,tag=pd_gas_mine_new] remove pd_gas_mine_new
kill @s
