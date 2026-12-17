# 跟踪标记：读取位置、判断是否已经停住。
execute store result score @s djzc444_pd.px run data get entity @s Pos[0] 100
execute store result score @s djzc444_pd.py run data get entity @s Pos[1] 100
execute store result score @s djzc444_pd.pz run data get entity @s Pos[2] 100

execute if score @s djzc444_pd.px = @s djzc444_pd.lx if score @s djzc444_pd.py = @s djzc444_pd.ly if score @s djzc444_pd.pz = @s djzc444_pd.lz run scoreboard players add @s djzc444_pd.still 1
execute unless score @s djzc444_pd.px = @s djzc444_pd.lx run scoreboard players set @s djzc444_pd.still 0
execute unless score @s djzc444_pd.py = @s djzc444_pd.ly run scoreboard players set @s djzc444_pd.still 0
execute unless score @s djzc444_pd.pz = @s djzc444_pd.lz run scoreboard players set @s djzc444_pd.still 0

execute store result score @s djzc444_pd.lx run data get entity @s Pos[0] 100
execute store result score @s djzc444_pd.ly run data get entity @s Pos[1] 100
execute store result score @s djzc444_pd.lz run data get entity @s Pos[2] 100

scoreboard players add @s djzc444_pd.fuse 1

# 连续 3 tick 位置不变 = 已落地/已爆炸；10 秒兜底。
execute if score @s djzc444_pd.still matches 3.. run function djzc444_pd:stratagem/projectile/land
execute if score @s djzc444_pd.fuse matches 200.. run function djzc444_pd:stratagem/projectile/land

# 飞行轨迹。
execute if score @s djzc444_pd.kind matches 1 run particle minecraft:dust{color:[1.0,0.15,0.05],scale:1.1} ~ ~ ~ 0.08 0.08 0.08 0 2 force
execute if score @s djzc444_pd.kind matches 2 run particle minecraft:dust{color:[0.1,1.0,0.2],scale:1.1} ~ ~ ~ 0.08 0.08 0.08 0 2 force
execute if score @s djzc444_pd.kind matches 3 run particle minecraft:end_rod ~ ~ ~ 0.04 0.04 0.04 0.02 2 force
