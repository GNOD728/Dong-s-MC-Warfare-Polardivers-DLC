# 冬季战场前线大致向西推进，各目标沿南北两侧设集结点
execute positioned ~ ~ ~-16 if loaded ~ ~ ~ run summon marker ~ ~ ~ {Tags:["pd_pve_goal","pd_pve_north"]}
execute positioned ~ ~ ~16 if loaded ~ ~ ~ run summon marker ~ ~ ~ {Tags:["pd_pve_goal","pd_pve_south"]}
execute store result score @s djzc444_pd.pve_lz run data get entity @s Pos[0] 1
