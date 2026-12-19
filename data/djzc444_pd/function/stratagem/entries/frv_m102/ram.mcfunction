# M-102 高速撞击伤害（对车头 2.8 格内非乘员实体造成 20 点穿盾伤害，敌我不分，10 tick 间隔）
scoreboard players set @s djzc444_pd.m_stomp 10
data modify storage djzc444_pd:stratagem combat set value {owner:0}
execute store result storage djzc444_pd:stratagem combat.owner int 1 run scoreboard players get @s djzc444_pd.owner
execute rotated ~ 0 positioned ^ ^0.8 ^2.2 run function djzc444_pd:stratagem/entries/frv_m102/ram_dmg with storage djzc444_pd:stratagem combat
execute on passengers if entity @s[type=player] run advancement grant @s only djzc444_pd:polardivers/frv_ram
