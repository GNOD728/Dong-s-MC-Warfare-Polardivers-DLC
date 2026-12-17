# 统一血池伤害中继：若前后受击村民受损，则按 0.1 HP 精度无损转发至主车体 800 HP 血池并回满中继体。
execute store result score #hb_hp djzc444_pd.calc run data get entity @s Health 10
execute if score #hb_hp djzc444_pd.calc matches 8000.. run return 0

scoreboard players set #hb_dmg djzc444_pd.calc 8000
scoreboard players operation #hb_dmg djzc444_pd.calc -= #hb_hp djzc444_pd.calc
data modify storage djzc444_pd:stratagem bastion set value {dmg:0.0d}
execute store result storage djzc444_pd:stratagem bastion.dmg double 0.1 run scoreboard players get #hb_dmg djzc444_pd.calc
execute as @e[type=horse,tag=pd_bastion_cur,limit=1] run function djzc444_pd:stratagem/entries/tank_bastion/relay_apply with storage djzc444_pd:stratagem bastion
data modify entity @s Health set value 800.0f
