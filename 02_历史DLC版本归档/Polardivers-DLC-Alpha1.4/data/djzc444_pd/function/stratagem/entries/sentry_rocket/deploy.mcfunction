# A/MLS-4X 火箭哨戒炮正式部署：1×1×2 重装建模，90 HP（比哨戒机枪多 30 血），30 秒寿命，单人上限 1 台。
function djzc444_pd:stratagem/fx/beam_kill

# 同一 owner 的旧火箭哨戒炮销毁（允许与 A/MG-43 机枪共存以支持一蓝二绿/双绿组合）。
scoreboard players operation #pd_owner djzc444_pd.owner = @s djzc444_pd.owner
execute as @e[type=armor_stand,tag=pd_rocket_sentry] if score @s djzc444_pd.owner = #pd_owner djzc444_pd.owner run function djzc444_pd:stratagem/entries/sentry_rocket/remove

scoreboard players add #next_sid djzc444_pd.sentry_id 1

kill @e[tag=pd_sentry_new]
kill @e[tag=pd_sentry_part_new]
execute at @s run summon minecraft:armor_stand ~ ~ ~ {Tags:["pd_sentry_new"],CustomName:{text:"A/MLS-4X 火箭哨戒炮",color:"green"},CustomNameVisible:1b,NoGravity:1b,Invulnerable:0b,Silent:1b,ShowArms:1b,NoBasePlate:1b,DisabledSlots:4144959,equipment:{head:{id:"minecraft:observer",count:1},chest:{id:"minecraft:netherite_chestplate",count:1},legs:{id:"minecraft:netherite_leggings",count:1},feet:{id:"minecraft:netherite_boots",count:1},mainhand:{id:"minecraft:crossbow",count:1},offhand:{id:"minecraft:firework_rocket",count:1}},Health:90f}
scoreboard players operation @e[tag=pd_sentry_new,limit=1] djzc444_pd.owner = @s djzc444_pd.owner
scoreboard players operation @e[tag=pd_sentry_new,limit=1] djzc444_pd.team = @s djzc444_pd.team
scoreboard players operation @e[tag=pd_sentry_new,limit=1] djzc444_pd.sentry_id = #next_sid djzc444_pd.sentry_id
scoreboard players set @e[tag=pd_sentry_new,limit=1] djzc444_pd.life 30
attribute @e[tag=pd_sentry_new,limit=1] minecraft:max_health base set 90
data merge entity @e[tag=pd_sentry_new,limit=1] {Health:90f}
execute if score @s djzc444_pd.team matches 1 run tag @e[tag=pd_sentry_new,limit=1] add pd_sentry_ct
execute if score @s djzc444_pd.team matches 2 run tag @e[tag=pd_sentry_new,limit=1] add pd_sentry_t
tag @e[tag=pd_sentry_new] add pd_rocket_sentry
tag @e[tag=pd_sentry_new] remove pd_sentry_new

# 1×1×2 重型三脚底座 + 火箭发射巢装饰件（与机枪明显区分）
execute at @s run summon minecraft:block_display ~ ~ ~ {Tags:["pd_sentry_part","pd_sentry_part_new"],block_state:{Name:"minecraft:polished_blackstone_slab"},transformation:{translation:[-0.5f,0f,-0.5f],scale:[1f,1f,1f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]},brightness:{sky:15,block:15}}
execute at @s run summon minecraft:block_display ~ ~0.5 ~ {Tags:["pd_sentry_part","pd_sentry_part_new"],block_state:{Name:"minecraft:yellow_concrete"},transformation:{translation:[-0.35f,0f,-0.35f],scale:[0.7f,0.95f,0.7f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]},brightness:{sky:15,block:15}}
execute at @s run summon minecraft:block_display ~ ~1.35 ~ {Tags:["pd_sentry_part","pd_sentry_part_new"],block_state:{Name:"minecraft:tnt"},transformation:{translation:[-0.42f,0f,-0.32f],scale:[0.84f,0.55f,0.64f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]},brightness:{sky:15,block:15}}
scoreboard players operation @e[tag=pd_sentry_part_new] djzc444_pd.sentry_id = #next_sid djzc444_pd.sentry_id
tag @e[tag=pd_sentry_part_new] remove pd_sentry_part_new

execute at @s run particle minecraft:dust{color:[0.1,1.0,0.2],scale:1.6} ~ ~1 ~ 0.4 1 0.4 0 30 force
execute at @s run playsound minecraft:block.beacon.activate master @a[distance=..48] ~ ~ ~ 0.8 1.0
execute at @s run title @a[distance=..24] actionbar {text:"A/MLS-4X 火箭哨戒炮 已部署 (90 HP)",color:"green"}

kill @s
