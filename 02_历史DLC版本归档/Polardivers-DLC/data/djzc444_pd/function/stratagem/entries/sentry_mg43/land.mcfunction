# 哨戒机枪落地部署：1×1×2 的可见装甲架 + 手持发射器，40 点生命。
execute at @s run summon minecraft:armor_stand ~ ~ ~ {Tags:["pd_sentry_new"],CustomName:'{"text":"A/MG-43 哨戒机枪","color":"green"}',CustomNameVisible:1b,NoGravity:1b,Invulnerable:0b,Silent:1b,ShowArms:1b,NoBasePlate:1b,DisabledSlots:4144959,HandItems:[{id:"minecraft:dispenser",count:1},{}],Health:40f}
scoreboard players operation @e[tag=pd_sentry_new] djzc444_pd.owner = @s djzc444_pd.owner
scoreboard players operation @e[tag=pd_sentry_new] djzc444_pd.team = @s djzc444_pd.team
scoreboard players set @e[tag=pd_sentry_new] djzc444_pd.life 120
attribute @e[tag=pd_sentry_new] minecraft:max_health base set 40
data merge entity @e[tag=pd_sentry_new] {Health:40f}
tag @e[tag=pd_sentry_new] add pd_sentry
tag @e[tag=pd_sentry_new] remove pd_sentry_new

# 绿色部署信标：2 秒后由 fx/beam_second 收起。
execute at @s run summon minecraft:block_display ~ ~ ~ {Tags:["pd_beam","pd_beam_new"],block_state:{Name:"minecraft:lime_stained_glass"},transformation:{translation:[0f,0f,0f],scale:[1f,8f,1f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]},brightness:{sky:15,block:15},width:1f,height:8f}
scoreboard players set @e[tag=pd_beam_new] djzc444_pd.life 2
tag @e[tag=pd_beam_new] remove pd_beam_new
execute at @s run particle minecraft:dust{color:[0.1,1.0,0.2],scale:1.4} ~ ~1 ~ 0.35 1 0.35 0 25 force
execute at @s run playsound minecraft:block.beacon.activate master @a[distance=..48] ~ ~ ~ 0.8 1.2
execute at @s run title @a[distance=..24] actionbar {text:"A/MG-43 哨戒机枪 已部署",color:"green"}

kill @s
