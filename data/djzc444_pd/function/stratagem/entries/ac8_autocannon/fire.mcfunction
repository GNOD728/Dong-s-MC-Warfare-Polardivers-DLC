# AC-8 机炮开火（站立右键触发；2.5 发/秒 = 8 tick CD；换弹中不可开火）
execute if score @s djzc444_pd.ac_rld matches 1.. run return 0
execute if score @s djzc444_pd.ac_cd matches 1.. run return 0

# 空弹夹提示：必须按住 Shift 蹲下换弹
execute if score @s djzc444_pd.ac_mag matches ..0 if score @s djzc444_pd.ac_res matches 1.. run playsound minecraft:block.dispenser.fail player @s ~ ~ ~ 0.9 0.8
execute if score @s djzc444_pd.ac_mag matches ..0 if score @s djzc444_pd.ac_res matches 1.. run title @s actionbar {text:"✖ 机炮弹夹已空！请按住 Shift 蹲下装填桥夹 (+5发/1.2s)",color:"red"}
execute if score @s djzc444_pd.ac_mag matches ..0 if score @s djzc444_pd.ac_res matches ..0 run playsound minecraft:block.dispenser.fail player @s ~ ~ ~ 0.9 0.6
execute if score @s djzc444_pd.ac_mag matches ..0 if score @s djzc444_pd.ac_res matches ..0 run title @s actionbar {text:"✖ AC-8 机炮 弹药已耗尽 (0/0)",color:"red"}
execute if score @s djzc444_pd.ac_mag matches ..0 run return 0

scoreboard players set @s djzc444_pd.ac_cd 8
execute unless score debug djzc.option matches 1 run scoreboard players remove @s djzc444_pd.ac_mag 1

kill @e[tag=pd_ac_proj_new]
execute anchored eyes positioned ^ ^ ^1.8 run summon minecraft:marker ~ ~ ~ {Tags:["pd_ac_proj","pd_ac_proj_new"]}
execute anchored eyes positioned ^ ^ ^1.8 run tp @e[type=marker,tag=pd_ac_proj_new,limit=1] ~ ~ ~ ~ ~
scoreboard players operation @e[type=marker,tag=pd_ac_proj_new,limit=1] djzc444_pd.owner = @s djzc444_pd.uid
scoreboard players operation @e[type=marker,tag=pd_ac_proj_new,limit=1] djzc444_pd.ac_mode = @s djzc444_pd.ac_mode
scoreboard players set @e[type=marker,tag=pd_ac_proj_new,limit=1] djzc444_pd.life 30
tag @e[type=marker,tag=pd_ac_proj_new] remove pd_ac_proj_new

# 触发冬战原版后坐力魔咒（djzc444:recoil 施加水平向后冲量并自动清除标记）+ Alpha 2.1 视角上抬后坐力
tag @s add djzc.recoil_fire
scoreboard players set #rc_lvl djzc444_pd.calc 4
function djzc444_pd:weapon/recoil_apply

execute anchored eyes run particle minecraft:flame ^ ^-0.1 ^1.5 0.12 0.12 0.12 0.05 10 force
execute anchored eyes run particle minecraft:smoke ^ ^-0.1 ^1.5 0.15 0.15 0.15 0.03 8 force
playsound minecraft:entity.firework_rocket.launch master @a[distance=..56] ~ ~ ~ 1.1 0.65
playsound minecraft:entity.generic.explode master @a[distance=..40] ~ ~ ~ 0.45 1.35

function djzc444_pd:stratagem/entries/ac8_autocannon/hud_ammo
