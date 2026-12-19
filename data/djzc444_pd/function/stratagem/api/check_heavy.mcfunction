# 统一重甲单位评判（@s = 受击目标实体）
# 满足以下任一条件即打上 pd_is_heavy 标签：
#   1) 实体真实护甲值 minecraft:armor >= 17（覆盖潜兵重甲 19、钻石/下界合金 20 及一切高护甲重装单位，排除 15 护甲的常规铁甲）
#   2) 属于装甲载具/炮台实体（外骨骼机甲本体/四肢、哨戒机枪、火箭哨戒炮）
tag @s remove pd_is_heavy
scoreboard players set #target_armor djzc444_pd.calc 0
execute store result score #target_armor djzc444_pd.calc run attribute @s minecraft:armor get
execute if score #target_armor djzc444_pd.calc matches 17.. run tag @s add pd_is_heavy
execute if entity @s[tag=pd_mech] run tag @s add pd_is_heavy
execute if entity @s[tag=pd_mech_hb] run tag @s add pd_is_heavy
execute if entity @s[tag=pd_bastion] run tag @s add pd_is_heavy
execute if entity @s[tag=pd_bastion_hb] run tag @s add pd_is_heavy
execute if entity @s[tag=pd_sentry] run tag @s add pd_is_heavy
execute if entity @s[tag=pd_rocket_sentry] run tag @s add pd_is_heavy
execute if entity @s[tag=pd_pelican_fly] run tag @s add pd_is_heavy
execute if entity @s[tag=pd_pelican_hb] run tag @s add pd_is_heavy
