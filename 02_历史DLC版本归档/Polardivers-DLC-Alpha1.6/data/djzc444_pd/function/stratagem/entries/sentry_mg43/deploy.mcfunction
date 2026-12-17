# A/MG-43 哨戒机枪正式部署：
# 本体采用 60 HP 隐形无AI村民（1×1×2 真实碰撞箱与真实生命值，可被剑、箭、解放者、反器材、爆炸等一切常规攻击扣血摧毁）；
# 视觉建模采用 Marker:1b 无碰撞盔甲架 + block_display，完全不遮挡受击判定，本体死亡瞬间自动同步销毁。
function djzc444_pd:stratagem/fx/beam_kill

# 销毁同一 owner 的旧 A/MG-43 机枪（允许与火箭哨戒炮共存）。
scoreboard players operation #pd_owner djzc444_pd.owner = @s djzc444_pd.owner
execute as @e[type=villager,tag=pd_sentry] if score @s djzc444_pd.owner = #pd_owner djzc444_pd.owner run function djzc444_pd:stratagem/entries/sentry_mg43/remove

scoreboard players add #next_sid djzc444_pd.sentry_id 1

kill @e[tag=pd_sentry_new]
kill @e[tag=pd_sentry_part_new]

# 1) 真实血量与受击本体（60 HP，击退抗性 1.0，无掉落，无声音）
execute at @s run summon minecraft:villager ~ ~ ~ {Tags:["pd_sentry_new"],CustomName:{text:"A/MG-43 哨戒机枪",color:"green"},CustomNameVisible:1b,NoAI:1b,Silent:1b,Invisible:1b,PersistenceRequired:1b,CanPickUpLoot:0b,DeathLootTable:"minecraft:empty",Invulnerable:0b}
scoreboard players operation @e[tag=pd_sentry_new,limit=1] djzc444_pd.owner = @s djzc444_pd.owner
scoreboard players operation @e[tag=pd_sentry_new,limit=1] djzc444_pd.team = @s djzc444_pd.team
scoreboard players operation @e[tag=pd_sentry_new,limit=1] djzc444_pd.sentry_id = #next_sid djzc444_pd.sentry_id
scoreboard players set @e[tag=pd_sentry_new,limit=1] djzc444_pd.life 30
attribute @e[tag=pd_sentry_new,limit=1] minecraft:max_health base set 60
attribute @e[tag=pd_sentry_new,limit=1] minecraft:knockback_resistance base set 1.0
data merge entity @e[tag=pd_sentry_new,limit=1] {Health:60f}
execute if score @s djzc444_pd.team matches 1 run tag @e[tag=pd_sentry_new,limit=1] add pd_sentry_ct
execute if score @s djzc444_pd.team matches 2 run tag @e[tag=pd_sentry_new,limit=1] add pd_sentry_t
tag @e[tag=pd_sentry_new] add pd_sentry
tag @e[tag=pd_sentry_new] remove pd_sentry_new

# 2) 视觉模型（Marker:1b 无碰撞，不阻挡任何攻击）
execute at @s run summon minecraft:armor_stand ~ ~ ~ {Tags:["pd_sentry_part","pd_sentry_visual","pd_sentry_part_new"],Marker:1b,NoGravity:1b,Invulnerable:1b,Silent:1b,ShowArms:1b,NoBasePlate:1b,DisabledSlots:4144959,equipment:{head:{id:"minecraft:dispenser",count:1},chest:{id:"minecraft:netherite_chestplate",count:1},legs:{id:"minecraft:golden_leggings",count:1},feet:{id:"minecraft:netherite_boots",count:1},mainhand:{id:"minecraft:crossbow",count:1}}}
execute at @s run summon minecraft:block_display ~ ~ ~ {Tags:["pd_sentry_part","pd_sentry_part_new"],block_state:{Name:"minecraft:blackstone_slab"},transformation:{translation:[-0.5f,0f,-0.5f],scale:[1f,1f,1f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]},brightness:{sky:15,block:15}}
execute at @s run summon minecraft:block_display ~ ~0.5 ~ {Tags:["pd_sentry_part","pd_sentry_part_new"],block_state:{Name:"minecraft:yellow_concrete"},transformation:{translation:[-0.3f,0f,-0.3f],scale:[0.6f,0.9f,0.6f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]},brightness:{sky:15,block:15}}
scoreboard players operation @e[tag=pd_sentry_part_new] djzc444_pd.sentry_id = #next_sid djzc444_pd.sentry_id
tag @e[tag=pd_sentry_part_new] remove pd_sentry_part_new

execute at @s run particle minecraft:dust{color:[0.1,1.0,0.2],scale:1.6} ~ ~1 ~ 0.4 1 0.4 0 30 force
execute at @s run particle minecraft:end_rod ~ ~1 ~ 0.2 1 0.2 0.02 20 force
execute at @s run playsound minecraft:block.beacon.activate master @a[distance=..48] ~ ~ ~ 0.8 1.2
execute at @s run title @a[distance=..24] actionbar {text:"A/MG-43 哨戒机枪 已部署 (60 HP)",color:"green"}

kill @s
