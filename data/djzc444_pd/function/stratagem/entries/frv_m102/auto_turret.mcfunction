# M-102 车顶自动箭矢炮台（原 MG-206 重机枪位改造为无人自动索敌炮台）：
# 数值：300 发备弹（Debug 无限）、3 发/秒（7 tick 间隔）、16 伤无重力高速直射箭矢、半径 25 格自动索敌。
# 无人驾驶时为中立单位，不主动开火
execute unless entity @s[tag=pd_has_driver] run return 0
execute if score @s djzc444_pd.m_cdr matches 1.. run return 0
execute if score @s djzc444_pd.m_ar matches ..0 run return 0

tag @e[tag=pd_frv_cand] remove pd_frv_cand
tag @e[tag=pd_frv_target] remove pd_frv_target
# 1) 收集 25 格内全部合法目标（敌方玩家 + 地表高差 -12..+24 格内非本队敌对生物）
execute if score @s djzc444_pd.team matches 1 at @s run tag @e[type=player,team=T,gamemode=!spectator,distance=..25] add pd_frv_cand
execute if score @s djzc444_pd.team matches 2 at @s run tag @e[type=player,team=CT,gamemode=!spectator,distance=..25] add pd_frv_cand
execute if score @s djzc444_pd.team matches 1 at @s positioned ~-25 ~-12 ~-25 run tag @e[type=#djzc444_pd:sentry_hostile,dx=50,dy=36,dz=50,team=!CT] add pd_frv_cand
execute if score @s djzc444_pd.team matches 2 at @s positioned ~-25 ~-12 ~-25 run tag @e[type=#djzc444_pd:sentry_hostile,dx=50,dy=36,dz=50,team=!T] add pd_frv_cand
execute unless score @s djzc444_pd.team matches 1..2 at @s positioned ~-25 ~-12 ~-25 run tag @e[type=#djzc444_pd:sentry_hostile,dx=50,dy=36,dz=50] add pd_frv_cand
# 2) 严格以车身坐标为圆心按真实距离排序，先打最近的敌人
execute at @s run tag @e[tag=pd_frv_cand,distance=..25,sort=nearest,limit=1] add pd_frv_target
tag @e[tag=pd_frv_cand] remove pd_frv_cand
execute unless entity @e[tag=pd_frv_target] run return 0

# 炮塔平滑转向目标（单条原子 tp facing，零抽搐）
execute rotated ~ 0 positioned ^ ^3.38 ^-1.55 as @e[type=block_display,tag=pd_frv_turret] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id at @s run tp @s ~ ~ ~ facing entity @e[tag=pd_frv_target,limit=1] eyes

# 扣弹与冷却（7 tick ≈ 3 发/秒）
execute unless score debug djzc.option matches 1 run scoreboard players remove @s djzc444_pd.m_ar 1
scoreboard players set @s djzc444_pd.m_cdr 7

# 计算车顶炮口到目标的归一化高速箭矢 Motion（约 2.4 格/tick，无重力直线飞行）
execute store result score #tx djzc444_pd.calc run data get entity @e[tag=pd_frv_target,limit=1] Pos[0] 100
execute store result score #ty djzc444_pd.calc run data get entity @e[tag=pd_frv_target,limit=1] Pos[1] 100
execute store result score #tz djzc444_pd.calc run data get entity @e[tag=pd_frv_target,limit=1] Pos[2] 100
execute store result score #sx djzc444_pd.calc run data get entity @s Pos[0] 100
execute store result score #sy djzc444_pd.calc run data get entity @s Pos[1] 100
execute store result score #sz djzc444_pd.calc run data get entity @s Pos[2] 100

scoreboard players add #ty djzc444_pd.calc 120
scoreboard players add #sy djzc444_pd.calc 425

scoreboard players operation #dx djzc444_pd.calc = #tx djzc444_pd.calc
scoreboard players operation #dx djzc444_pd.calc -= #sx djzc444_pd.calc
scoreboard players operation #dy djzc444_pd.calc = #ty djzc444_pd.calc
scoreboard players operation #dy djzc444_pd.calc -= #sy djzc444_pd.calc
scoreboard players operation #dz djzc444_pd.calc = #tz djzc444_pd.calc
scoreboard players operation #dz djzc444_pd.calc -= #sz djzc444_pd.calc

scoreboard players operation #ax djzc444_pd.calc = #dx djzc444_pd.calc
execute if score #ax djzc444_pd.calc matches ..-1 run scoreboard players operation #ax djzc444_pd.calc *= #neg1 djzc444_pd.const
scoreboard players operation #ay djzc444_pd.calc = #dy djzc444_pd.calc
execute if score #ay djzc444_pd.calc matches ..-1 run scoreboard players operation #ay djzc444_pd.calc *= #neg1 djzc444_pd.const
scoreboard players operation #az djzc444_pd.calc = #dz djzc444_pd.calc
execute if score #az djzc444_pd.calc matches ..-1 run scoreboard players operation #az djzc444_pd.calc *= #neg1 djzc444_pd.const
scoreboard players operation #mag djzc444_pd.calc = #ax djzc444_pd.calc
execute if score #ay djzc444_pd.calc > #mag djzc444_pd.calc run scoreboard players operation #mag djzc444_pd.calc = #ay djzc444_pd.calc
execute if score #az djzc444_pd.calc > #mag djzc444_pd.calc run scoreboard players operation #mag djzc444_pd.calc = #az djzc444_pd.calc
execute if score #mag djzc444_pd.calc matches ..100 run scoreboard players set #mag djzc444_pd.calc 100

scoreboard players operation #mx djzc444_pd.calc = #dx djzc444_pd.calc
scoreboard players operation #mx djzc444_pd.calc *= #2400 djzc444_pd.const
scoreboard players operation #mx djzc444_pd.calc /= #mag djzc444_pd.calc
scoreboard players operation #my djzc444_pd.calc = #dy djzc444_pd.calc
scoreboard players operation #my djzc444_pd.calc *= #2400 djzc444_pd.const
scoreboard players operation #my djzc444_pd.calc /= #mag djzc444_pd.calc
scoreboard players operation #mz djzc444_pd.calc = #dz djzc444_pd.calc
scoreboard players operation #mz djzc444_pd.calc *= #2400 djzc444_pd.const
scoreboard players operation #mz djzc444_pd.calc /= #mag djzc444_pd.calc

# 从车顶炮口上方 (y+4.25) 沿瞄准方向前推 3.0 格发射无重力高速箭矢（crit:0b 防止暴击随机翻倍；MC 箭矢实际伤 = damage × 速度≈2.45，故 normal=6.5d≈16伤，heavy=8.2d≈20伤）
kill @e[tag=pd_frv_arrow_new]
execute as @e[tag=pd_frv_target,limit=1] run function djzc444_pd:stratagem/api/check_heavy
execute unless score #is_heavy djzc444_pd.calc matches 1 rotated ~ 0 positioned ^ ^4.25 ^-1.10 facing entity @e[tag=pd_frv_target,limit=1] eyes positioned ^ ^ ^3.0 run summon minecraft:arrow ~ ~ ~ {Tags:["pd_sentry_arrow","pd_frv_arrow_new"],NoGravity:1b,damage:6.5d,pickup:0b,crit:0b,Motion:[0.0d,0.0d,0.0d]}
execute if score #is_heavy djzc444_pd.calc matches 1 rotated ~ 0 positioned ^ ^4.25 ^-1.10 facing entity @e[tag=pd_frv_target,limit=1] eyes positioned ^ ^ ^3.0 run summon minecraft:arrow ~ ~ ~ {Tags:["pd_sentry_arrow","pd_frv_arrow_new"],NoGravity:1b,damage:8.2d,pickup:0b,crit:0b,Motion:[0.0d,0.0d,0.0d]}
data modify entity @e[type=minecraft:arrow,tag=pd_frv_arrow_new,limit=1] Owner set from entity @s UUID
data modify storage djzc444_pd:stratagem combat set value {owner:0}
execute store result storage djzc444_pd:stratagem combat.owner int 1 run scoreboard players get @s djzc444_pd.owner
function djzc444_pd:stratagem/entries/frv_m102/set_arrow_owner with storage djzc444_pd:stratagem combat
scoreboard players set @e[tag=pd_frv_arrow_new,limit=1] djzc444_pd.life 75
execute store result entity @e[tag=pd_frv_arrow_new,limit=1] Motion[0] double 0.001 run scoreboard players get #mx djzc444_pd.calc
execute store result entity @e[tag=pd_frv_arrow_new,limit=1] Motion[1] double 0.001 run scoreboard players get #my djzc444_pd.calc
execute store result entity @e[tag=pd_frv_arrow_new,limit=1] Motion[2] double 0.001 run scoreboard players get #mz djzc444_pd.calc
tag @e[tag=pd_frv_arrow_new] remove pd_frv_arrow_new

execute rotated ~ 0 run particle minecraft:flame ^ ^3.82 ^-0.4 0.08 0.08 0.08 0.02 3 force
playsound minecraft:entity.arrow.shoot master @a[distance=..48] ~ ~3.8 ~ 0.9 1.15
tag @e[tag=pd_frv_target] remove pd_frv_target
