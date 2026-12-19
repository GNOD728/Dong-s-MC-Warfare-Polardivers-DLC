# 前/中中继受击箱：按 0.1 HP 精度直接扣减主车体 400 HP 血池（零马匹受惊停滞）并回满中继体
execute store result score #hb_hp djzc444_pd.calc run data get entity @s Health 10
execute if score #hb_hp djzc444_pd.calc matches 4000.. run return 0

scoreboard players set #hb_dmg djzc444_pd.calc 4000
scoreboard players operation #hb_dmg djzc444_pd.calc -= #hb_hp djzc444_pd.calc
execute as @e[type=minecraft:happy_ghast,tag=pd_pelican_cur,limit=1] at @s run function djzc444_pd:stratagem/entries/pelican_transport/relay_apply
data modify entity @s Health set value 400.0f