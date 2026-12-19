# 将中继受击箱伤害直接扣减至主体 happy_ghast（零受击停滞）并给予明显受击音效/火花/低血警报反馈
execute store result score #cur_hp djzc444_pd.calc run data get entity @s Health 10
scoreboard players operation #cur_hp djzc444_pd.calc -= #hb_dmg djzc444_pd.calc

# 明显受击反馈：金属装甲受击声 + 火花烟雾 + 血量 <= 150 驾驶舱告警音
playsound minecraft:entity.iron_golem.hurt master @a[distance=..40] ~ ~1 ~ 1.1 0.85
playsound minecraft:block.anvil.place master @a[distance=..28] ~ ~1 ~ 0.45 1.35
particle minecraft:crit ~ ~1.2 ~ 1.4 0.7 1.4 0.15 16 force
particle minecraft:smoke ~ ~1.2 ~ 1.2 0.6 1.2 0.05 10 force
execute if score #cur_hp djzc444_pd.calc matches 1..1500 run playsound minecraft:block.note_block.bit master @a[distance=..12] ~ ~1 ~ 0.9 1.8

execute if score #cur_hp djzc444_pd.calc matches ..0 run data modify entity @s Health set value 0.0f
execute if score #cur_hp djzc444_pd.calc matches ..0 run return 0
execute store result entity @s Health float 0.1 run scoreboard players get #cur_hp djzc444_pd.calc
