# 检查枪口至目标的通道。爆炸半径内有友军则改发普通箭。
scoreboard players set #steps djzc444_pd.pve_calc 43
tag @s add pd_pve_shooter
execute positioned ~ ~1.5 ~ positioned ^ ^ ^0.75 run function djzc444_pd:pve/trace
tag @s remove pd_pve_shooter
