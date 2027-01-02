# 初始化新生成的 PVE 怪物（支持波次刷怪与管理员刷怪蛋）
# 阵营 T、专属基准血量/护甲/韧性/攻击力 + 难度倍率缩放
team join T @s
data merge entity @s {CanJoinRaid:0b,PersistenceRequired:1b}


# 1) 设定各兵种专属基准数值（适配冬战/潜兵武器伤害，普通兵低甲，重甲单位保留反装甲判定）
scoreboard players set #base_hp djzc444_pd.pve_calc 16
execute if entity @s[tag=pd_pve_assault] run scoreboard players set #base_hp djzc444_pd.pve_calc 16
execute if entity @s[tag=pd_pve_assault] run attribute @s minecraft:armor base set 0.0

execute if entity @s[tag=pd_pve_sanlian] run scoreboard players set #base_hp djzc444_pd.pve_calc 20
execute if entity @s[tag=pd_pve_sanlian] run attribute @s minecraft:armor base set 2.0
execute if entity @s[tag=pd_pve_sanlian] run attribute @s minecraft:armor_toughness base set 0.0

execute if entity @s[tag=pd_pve_berserk] run scoreboard players set #base_hp djzc444_pd.pve_calc 18
execute if entity @s[tag=pd_pve_berserk] run attribute @s minecraft:armor base set 2.0
execute if entity @s[tag=pd_pve_berserk] run attribute @s minecraft:attack_damage base set 10.0

execute if entity @s[tag=pd_pve_witch] run scoreboard players set #base_hp djzc444_pd.pve_calc 22
execute if entity @s[tag=pd_pve_witch] run attribute @s minecraft:armor base set 0.0

execute if entity @s[tag=pd_pve_evoker] run scoreboard players set #base_hp djzc444_pd.pve_calc 30
execute if entity @s[tag=pd_pve_evoker] run attribute @s minecraft:armor base set 2.0
execute if entity @s[tag=pd_pve_evoker] run attribute @s minecraft:armor_toughness base set 0.0

execute if entity @s[tag=pd_pve_heavy] run scoreboard players set #base_hp djzc444_pd.pve_calc 100
execute if entity @s[tag=pd_pve_heavy] run attribute @s minecraft:armor base set 18.0
execute if entity @s[tag=pd_pve_heavy] run attribute @s minecraft:armor_toughness base set 4.0
execute if entity @s[tag=pd_pve_heavy] run attribute @s minecraft:knockback_resistance base set 0.9
execute if entity @s[tag=pd_pve_heavy] run attribute @s minecraft:attack_damage base set 18.0

execute if entity @s[tag=pd_pve_captain] run scoreboard players set #base_hp djzc444_pd.pve_calc 40
execute if entity @s[tag=pd_pve_captain] run attribute @s minecraft:armor base set 8.0
execute if entity @s[tag=pd_pve_captain] run attribute @s minecraft:armor_toughness base set 2.0
execute if entity @s[tag=pd_pve_captain] run attribute @s minecraft:attack_damage base set 14.0
execute if entity @s[tag=pd_pve_captain] run data modify entity @s Glowing set value 1b

execute if entity @s[tag=pd_bot] run function djzc444_pd:pve/bot/stats
# 2) 按当前难度倍率 #hp_mult（80~110）缩放最大生命值
execute unless score #hp_mult djzc444_pd.pve matches 1.. run scoreboard players set #hp_mult djzc444_pd.pve 115
scoreboard players operation #base_hp djzc444_pd.pve_calc *= #hp_mult djzc444_pd.pve
scoreboard players operation #base_hp djzc444_pd.pve_calc /= #100 djzc444_pd.const
execute if score #base_hp djzc444_pd.pve_calc matches ..0 run scoreboard players set #base_hp djzc444_pd.pve_calc 1
execute if score #base_hp djzc444_pd.pve_calc matches 1025.. run scoreboard players set #base_hp djzc444_pd.pve_calc 1024
data modify storage djzc444_pd:pve mob_hp set value {hp:60}
execute store result storage djzc444_pd:pve mob_hp.hp int 1 run scoreboard players get #base_hp djzc444_pd.pve_calc
function djzc444_pd:pve/mob_apply_hp with storage djzc444_pd:pve mob_hp

# 正面与左右两翼轮转，分配独立于双出生点
scoreboard players set #three djzc444_pd.pve_calc 3
scoreboard players operation @s djzc444_pd.pve_lx = #role_idx djzc444_pd.pve
scoreboard players operation @s djzc444_pd.pve_lx %= #three djzc444_pd.pve_calc
scoreboard players set @s djzc444_pd.pve_lz -1
scoreboard players set @s djzc444_pd.pve_stuck 0
# 3) 战术分队：60% 占点突击组 (pd_pve_capper) / 40% 猎杀追击组 (pd_pve_hunter)
# 重甲劫掠兽与袭击队长优先带队冲点，三连/女巫偏向追击压制玩家
tag @s remove pd_pve_capper
tag @s remove pd_pve_hunter
scoreboard players set #r5 djzc444_pd.pve_calc 5
scoreboard players operation #rmod djzc444_pd.pve_calc = #role_idx djzc444_pd.pve
scoreboard players operation #rmod djzc444_pd.pve_calc %= #r5 djzc444_pd.pve_calc
scoreboard players add #role_idx djzc444_pd.pve 1
execute if score #rmod djzc444_pd.pve_calc matches 0..2 run tag @s add pd_pve_capper
execute if score #rmod djzc444_pd.pve_calc matches 3..4 run tag @s add pd_pve_hunter
execute if entity @s[tag=pd_pve_heavy] run tag @s add pd_pve_capper
execute if entity @s[tag=pd_pve_heavy] run tag @s remove pd_pve_hunter
execute if entity @s[tag=pd_pve_captain] run tag @s add pd_pve_capper
execute if entity @s[tag=pd_pve_captain] run tag @s remove pd_pve_hunter
execute if entity @s[tag=pd_pve_sanlian] if score #rmod djzc444_pd.pve_calc matches 2..4 run tag @s add pd_pve_hunter
execute if entity @s[tag=pd_pve_sanlian] if score #rmod djzc444_pd.pve_calc matches 2..4 run tag @s remove pd_pve_capper
execute if entity @s[tag=pd_pve_witch] run tag @s add pd_pve_hunter
execute if entity @s[tag=pd_pve_witch] run tag @s remove pd_pve_capper

execute store result score @s djzc444_pd.pve_x run data get entity @s Pos[0] 1
execute store result score @s djzc444_pd.pve_z run data get entity @s Pos[2] 1
execute unless entity @s[tag=pd_bot] run function djzc444_pd:pve/mob_speed
execute if entity @s[tag=pd_bot] run function djzc444_pd:pve/bot/setup
particle minecraft:angry_villager ~ ~1.5 ~ 0.4 0.4 0.4 0.05 6 force
tag @s remove pd_pve_new
