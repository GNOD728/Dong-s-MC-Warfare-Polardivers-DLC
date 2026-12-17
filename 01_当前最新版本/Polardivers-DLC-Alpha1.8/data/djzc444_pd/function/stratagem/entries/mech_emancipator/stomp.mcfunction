# 机甲行走践踏：25 点无视盾牌伤害（minecraft:indirect_magic），不分敌我（排除机甲自身、部位受击体与当前驾驶员）。
scoreboard players set @s djzc444_pd.m_stomp 10
particle minecraft:cloud ~ ~0.15 ~ 1.1 0.1 1.1 0.06 10 force
playsound minecraft:block.anvil.land master @a[distance=..28] ~ ~ ~ 0.3 0.55

data modify storage djzc444_pd:stratagem combat set value {owner:0}
execute store result storage djzc444_pd:stratagem combat.owner int 1 run scoreboard players get @s djzc444_pd.owner
function djzc444_pd:stratagem/entries/mech_emancipator/stomp_dmg with storage djzc444_pd:stratagem combat
