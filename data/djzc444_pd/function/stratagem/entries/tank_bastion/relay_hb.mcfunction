# 统一血池伤害中继：若前/中/后受击村民受损，按 0.1 HP 精度直接扣减主车体 Health（不触发马匹受惊停滞）并回满中继体。
execute store result score #hb_hp djzc444_pd.calc run data get entity @s Health 10
execute if score #hb_hp djzc444_pd.calc matches 8000.. run return 0

scoreboard players set #hb_dmg djzc444_pd.calc 8000
scoreboard players operation #hb_dmg djzc444_pd.calc -= #hb_hp djzc444_pd.calc
execute as @e[type=horse,tag=pd_bastion_cur,limit=1] at @s run function djzc444_pd:stratagem/entries/tank_bastion/relay_apply
data modify entity @s Health set value 800.0f
