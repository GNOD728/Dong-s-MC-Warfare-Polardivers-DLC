# 宏函数：从 120mm 主炮炮口发射超高初速穿甲高爆弹（70 tick = 3.5s 装填冷却）
execute unless score debug djzc.option matches 1 run scoreboard players remove @e[type=horse,tag=pd_bastion_cur,limit=1] djzc444_pd.m_al 1
scoreboard players set @e[type=horse,tag=pd_bastion_cur,limit=1] djzc444_pd.m_cdl 70

kill @e[tag=pd_b_shell_new]
$execute at @e[type=horse,tag=pd_bastion_cur,limit=1] rotated $(yaw) 0 positioned ^ ^2.24 ^7.1 run summon minecraft:marker ~ ~ ~ {Tags:["pd_b_shell","pd_b_shell_new"],Rotation:[$(yaw),$(pitch)]}
scoreboard players operation @e[type=marker,tag=pd_b_shell_new,limit=1] djzc444_pd.owner = @s djzc444_pd.uid
scoreboard players operation @e[type=marker,tag=pd_b_shell_new,limit=1] djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id
scoreboard players set @e[type=marker,tag=pd_b_shell_new,limit=1] djzc444_pd.life 40
scoreboard players set @e[type=marker,tag=pd_b_shell_new,limit=1] djzc444_pd.still 0

# 炮口炽热冲击波与重炮轰鸣
execute at @e[type=marker,tag=pd_b_shell_new,limit=1] run particle minecraft:explosion ~ ~ ~ 0.25 0.25 0.25 0 1 force
execute at @e[type=marker,tag=pd_b_shell_new,limit=1] run particle minecraft:flame ~ ~ ~ 0.35 0.35 0.35 0.12 20 force
execute at @e[type=marker,tag=pd_b_shell_new,limit=1] run particle minecraft:campfire_cosy_smoke ~ ~ ~ 0.45 0.45 0.45 0.08 16 force
execute at @e[type=marker,tag=pd_b_shell_new,limit=1] run playsound minecraft:entity.generic.explode master @a[distance=..96] ~ ~ ~ 1.6 0.65
execute at @e[type=marker,tag=pd_b_shell_new,limit=1] run playsound minecraft:entity.iron_golem.hurt master @a[distance=..48] ~ ~ ~ 0.9 0.55

tag @e[type=marker,tag=pd_b_shell_new] remove pd_b_shell_new
