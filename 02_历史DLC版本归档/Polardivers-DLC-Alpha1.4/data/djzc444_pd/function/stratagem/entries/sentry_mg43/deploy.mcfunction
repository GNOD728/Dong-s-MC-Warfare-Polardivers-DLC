# 哨戒机枪正式部署：1×1×2 可见建模（1.21.11 equipment 语法）+ 2 个 block_display 装饰件。
# GPT 数值：60 HP、30 秒寿命、单人同时 1 台。

# 收起绿色信标柱。
function djzc444_pd:stratagem/fx/beam_kill

# 同一 owner 的旧 A/MG-43 机枪销毁（允许与不同型号的火箭哨戒炮共存以支持双绿组合）。
scoreboard players operation #pd_owner djzc444_pd.owner = @s djzc444_pd.owner
execute as @e[type=armor_stand,tag=pd_sentry] if score @s djzc444_pd.owner = #pd_owner djzc444_pd.owner run function djzc444_pd:stratagem/entries/sentry_mg43/remove

# 新哨戒唯一编号（装饰件共用同一 sentry_id）。
scoreboard players add #next_sid djzc444_pd.sentry_id 1

kill @e[tag=pd_sentry_new]
kill @e[tag=pd_sentry_part_new]
execute at @s run summon minecraft:armor_stand ~ ~ ~ {Tags:["pd_sentry_new"],CustomName:{text:"A/MG-43 哨戒机枪",color:"green"},CustomNameVisible:1b,NoGravity:1b,Invulnerable:0b,Silent:1b,ShowArms:1b,NoBasePlate:1b,DisabledSlots:4144959,equipment:{head:{id:"minecraft:dispenser",count:1},chest:{id:"minecraft:netherite_chestplate",count:1},legs:{id:"minecraft:golden_leggings",count:1},feet:{id:"minecraft:netherite_boots",count:1},mainhand:{id:"minecraft:crossbow",count:1}},Health:60f}
scoreboard players operation @e[tag=pd_sentry_new,limit=1] djzc444_pd.owner = @s djzc444_pd.owner
scoreboard players operation @e[tag=pd_sentry_new,limit=1] djzc444_pd.team = @s djzc444_pd.team
scoreboard players operation @e[tag=pd_sentry_new,limit=1] djzc444_pd.sentry_id = #next_sid djzc444_pd.sentry_id
scoreboard players set @e[tag=pd_sentry_new,limit=1] djzc444_pd.life 30
attribute @e[tag=pd_sentry_new,limit=1] minecraft:max_health base set 60
data merge entity @e[tag=pd_sentry_new,limit=1] {Health:60f}
execute if score @s djzc444_pd.team matches 1 run tag @e[tag=pd_sentry_new,limit=1] add pd_sentry_ct
execute if score @s djzc444_pd.team matches 2 run tag @e[tag=pd_sentry_new,limit=1] add pd_sentry_t
tag @e[tag=pd_sentry_new] add pd_sentry
tag @e[tag=pd_sentry_new] remove pd_sentry_new

# 底座：黑石台阶。
execute at @s run summon minecraft:block_display ~ ~ ~ {Tags:["pd_sentry_part","pd_sentry_part_new"],block_state:{Name:"minecraft:blackstone_slab"},transformation:{translation:[-0.5f,0f,-0.5f],scale:[1f,1f,1f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]},brightness:{sky:15,block:15}}
# 机匣：黄黑配色中的黄色主机匣（黑/黄细节由装甲架装备补足）。
execute at @s run summon minecraft:block_display ~ ~0.5 ~ {Tags:["pd_sentry_part","pd_sentry_part_new"],block_state:{Name:"minecraft:yellow_concrete"},transformation:{translation:[-0.3f,0f,-0.3f],scale:[0.6f,0.9f,0.6f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]},brightness:{sky:15,block:15}}
scoreboard players operation @e[tag=pd_sentry_part_new] djzc444_pd.sentry_id = #next_sid djzc444_pd.sentry_id
tag @e[tag=pd_sentry_part_new] remove pd_sentry_part_new

execute at @s run particle minecraft:dust{color:[0.1,1.0,0.2],scale:1.6} ~ ~1 ~ 0.4 1 0.4 0 30 force
execute at @s run particle minecraft:end_rod ~ ~1 ~ 0.2 1 0.2 0.02 20 force
execute at @s run playsound minecraft:block.beacon.activate master @a[distance=..48] ~ ~ ~ 0.8 1.2
execute at @s run title @a[distance=..24] actionbar {text:"A/MG-43 哨戒机枪 已部署",color:"green"}

kill @s
