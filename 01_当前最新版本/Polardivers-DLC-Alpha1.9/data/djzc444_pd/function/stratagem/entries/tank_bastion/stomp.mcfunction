# 堡垒重型履带碾压：45 点无视盾牌伤害（minecraft:indirect_magic），敌我不分（排除本车、受击箱、炮手座及车内乘员）
scoreboard players set @s djzc444_pd.m_stomp 12
particle minecraft:cloud ~ ~0.15 ~ 1.6 0.1 1.6 0.08 14 force
playsound minecraft:block.anvil.land master @a[distance=..32] ~ ~ ~ 0.35 0.45

data modify storage djzc444_pd:stratagem combat set value {owner:0}
execute store result storage djzc444_pd:stratagem combat.owner int 1 run scoreboard players get @s djzc444_pd.owner
function djzc444_pd:stratagem/entries/tank_bastion/stomp_dmg with storage djzc444_pd:stratagem combat
