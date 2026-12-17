# 取 A/B/C/D 四个传送点的水平包围盒。
execute store result score #point djzc444_pd.drop_invul run data get storage djzc:map tp_a.x
scoreboard players operation #xmin djzc444_pd.drop_invul = #point djzc444_pd.drop_invul
scoreboard players operation #xmax djzc444_pd.drop_invul = #point djzc444_pd.drop_invul
execute store result score #point djzc444_pd.drop_invul run data get storage djzc:map tp_b.x
scoreboard players operation #xmin djzc444_pd.drop_invul < #point djzc444_pd.drop_invul
scoreboard players operation #xmax djzc444_pd.drop_invul > #point djzc444_pd.drop_invul
execute store result score #point djzc444_pd.drop_invul run data get storage djzc:map tp_c.x
scoreboard players operation #xmin djzc444_pd.drop_invul < #point djzc444_pd.drop_invul
scoreboard players operation #xmax djzc444_pd.drop_invul > #point djzc444_pd.drop_invul
execute store result score #point djzc444_pd.drop_invul run data get storage djzc:map tp_d.x
scoreboard players operation #xmin djzc444_pd.drop_invul < #point djzc444_pd.drop_invul
scoreboard players operation #xmax djzc444_pd.drop_invul > #point djzc444_pd.drop_invul
execute store result storage djzc444_pd:drop xmin int 1 run scoreboard players get #xmin djzc444_pd.drop_invul
execute store result storage djzc444_pd:drop xmax int 1 run scoreboard players get #xmax djzc444_pd.drop_invul
execute store result score #point djzc444_pd.drop_invul run data get storage djzc:map tp_a.z
scoreboard players operation #zmin djzc444_pd.drop_invul = #point djzc444_pd.drop_invul
scoreboard players operation #zmax djzc444_pd.drop_invul = #point djzc444_pd.drop_invul
execute store result score #point djzc444_pd.drop_invul run data get storage djzc:map tp_b.z
scoreboard players operation #zmin djzc444_pd.drop_invul < #point djzc444_pd.drop_invul
scoreboard players operation #zmax djzc444_pd.drop_invul > #point djzc444_pd.drop_invul
execute store result score #point djzc444_pd.drop_invul run data get storage djzc:map tp_c.z
scoreboard players operation #zmin djzc444_pd.drop_invul < #point djzc444_pd.drop_invul
scoreboard players operation #zmax djzc444_pd.drop_invul > #point djzc444_pd.drop_invul
execute store result score #point djzc444_pd.drop_invul run data get storage djzc:map tp_d.z
scoreboard players operation #zmin djzc444_pd.drop_invul < #point djzc444_pd.drop_invul
scoreboard players operation #zmax djzc444_pd.drop_invul > #point djzc444_pd.drop_invul
execute store result storage djzc444_pd:drop zmin int 1 run scoreboard players get #zmin djzc444_pd.drop_invul
execute store result storage djzc444_pd:drop zmax int 1 run scoreboard players get #zmax djzc444_pd.drop_invul
function djzc444_pd:drop/roll with storage djzc444_pd:drop
