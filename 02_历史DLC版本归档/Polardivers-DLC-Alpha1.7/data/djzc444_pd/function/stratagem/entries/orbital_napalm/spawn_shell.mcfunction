# 在以信标为中心的半径 15 格圆形区域内随机采样落点 (dx, dz)，召唤地表探针自动扫描真实地面/屋顶高度。
execute store result score #np_dx djzc444_pd.calc run random value -15..15
execute store result score #np_dz djzc444_pd.calc run random value -15..15

# 圆形截断：若 dx^2 + dz^2 > 225（四角区域），等比缩放到 0.7 倍，保证 100% 落在半径 15 格圆内。
scoreboard players operation #np_r2 djzc444_pd.calc = #np_dx djzc444_pd.calc
scoreboard players operation #np_r2 djzc444_pd.calc *= #np_dx djzc444_pd.calc
scoreboard players operation #np_z2 djzc444_pd.calc = #np_dz djzc444_pd.calc
scoreboard players operation #np_z2 djzc444_pd.calc *= #np_dz djzc444_pd.calc
scoreboard players operation #np_r2 djzc444_pd.calc += #np_z2 djzc444_pd.calc

execute if score #np_r2 djzc444_pd.calc matches 226.. run scoreboard players operation #np_dx djzc444_pd.calc *= #7 djzc444_pd.const
execute if score #np_r2 djzc444_pd.calc matches 226.. run scoreboard players operation #np_dx djzc444_pd.calc /= #10 djzc444_pd.const
execute if score #np_r2 djzc444_pd.calc matches 226.. run scoreboard players operation #np_dz djzc444_pd.calc *= #7 djzc444_pd.const
execute if score #np_r2 djzc444_pd.calc matches 226.. run scoreboard players operation #np_dz djzc444_pd.calc /= #10 djzc444_pd.const

data modify storage djzc444_pd:stratagem napalm set value {dx:0,dz:0}
execute store result storage djzc444_pd:stratagem napalm.dx int 1 run scoreboard players get #np_dx djzc444_pd.calc
execute store result storage djzc444_pd:stratagem napalm.dz int 1 run scoreboard players get #np_dz djzc444_pd.calc

function djzc444_pd:stratagem/entries/orbital_napalm/place_probe with storage djzc444_pd:stratagem napalm
