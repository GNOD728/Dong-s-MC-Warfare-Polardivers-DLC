# 在布撒器周围半径 3..12 格圆环内随机采样地雷落点 (dx, dz)，自动探测真实地表高度放置贴地地雷。
execute store result score #gm_dx djzc444_pd.calc run random value -12..12
execute store result score #gm_dz djzc444_pd.calc run random value -12..12

# 排除中心 2 格内重叠堆叠
execute if score #gm_dx djzc444_pd.calc matches -2..2 if score #gm_dz djzc444_pd.calc matches -2..2 run scoreboard players set #gm_dx djzc444_pd.calc 5

# 圆形截断：若 dx^2 + dz^2 > 144，缩放到 0.7 倍保证落在半径 12 格圆内
scoreboard players operation #gm_r2 djzc444_pd.calc = #gm_dx djzc444_pd.calc
scoreboard players operation #gm_r2 djzc444_pd.calc *= #gm_dx djzc444_pd.calc
scoreboard players operation #gm_z2 djzc444_pd.calc = #gm_dz djzc444_pd.calc
scoreboard players operation #gm_z2 djzc444_pd.calc *= #gm_dz djzc444_pd.calc
scoreboard players operation #gm_r2 djzc444_pd.calc += #gm_z2 djzc444_pd.calc

execute if score #gm_r2 djzc444_pd.calc matches 145.. run scoreboard players operation #gm_dx djzc444_pd.calc *= #7 djzc444_pd.const
execute if score #gm_r2 djzc444_pd.calc matches 145.. run scoreboard players operation #gm_dx djzc444_pd.calc /= #10 djzc444_pd.const
execute if score #gm_r2 djzc444_pd.calc matches 145.. run scoreboard players operation #gm_dz djzc444_pd.calc *= #7 djzc444_pd.const
execute if score #gm_r2 djzc444_pd.calc matches 145.. run scoreboard players operation #gm_dz djzc444_pd.calc /= #10 djzc444_pd.const

data modify storage djzc444_pd:stratagem gmine set value {dx:0,dz:0}
execute store result storage djzc444_pd:stratagem gmine.dx int 1 run scoreboard players get #gm_dx djzc444_pd.calc
execute store result storage djzc444_pd:stratagem gmine.dz int 1 run scoreboard players get #gm_dz djzc444_pd.calc

function djzc444_pd:stratagem/entries/gas_mines/place_probe with storage djzc444_pd:stratagem gmine
