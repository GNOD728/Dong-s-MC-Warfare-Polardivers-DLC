# 同时按下 A+D 手动换弹触发（或空仓自动换弹倒计时）
execute if score @s djzc444_pd.scorch_rld matches 0 if predicate djzc444_pd:holding_scorcher_mainhand if predicate djzc444_pd:input_a if predicate djzc444_pd:input_d if score @s djzc444_pd.scorch_mag matches ..19 if score @s djzc444_pd.scorch_res matches 1.. run scoreboard players set @s djzc444_pd.scorch_rld 50
execute unless score @s djzc444_pd.scorch_rld matches 1.. run return 0

scoreboard players remove @s djzc444_pd.scorch_rld 1
execute if score @s djzc444_pd.scorch_rld matches 1.. run return run title @s actionbar {text:"[PLAS-1 焦土] 换弹中 (2.5s)...",color:"aqua"}

# 换弹完成：从备弹补满至 20
scoreboard players set #sc_need djzc444_pd.calc 20
scoreboard players operation #sc_need djzc444_pd.calc -= @s djzc444_pd.scorch_mag
execute if score #sc_need djzc444_pd.calc > @s djzc444_pd.scorch_res run scoreboard players operation #sc_need djzc444_pd.calc = @s djzc444_pd.scorch_res
scoreboard players operation @s djzc444_pd.scorch_mag += #sc_need djzc444_pd.calc
scoreboard players operation @s djzc444_pd.scorch_res -= #sc_need djzc444_pd.calc
playsound minecraft:block.iron_door.close player @s ~ ~ ~ 0.9 1.5
function djzc444_pd:weapon/scorcher_hud
