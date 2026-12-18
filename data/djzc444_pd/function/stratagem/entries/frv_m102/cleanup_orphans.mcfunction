# 若主体 M-102 马已阵亡，由捕获体触发殉爆与全部件清理
scoreboard players operation #chk_mid djzc444_pd.mech_id = @s djzc444_pd.mech_id
scoreboard players set #alive djzc444_pd.calc 0
execute as @e[type=horse,tag=pd_frv] if score @s djzc444_pd.mech_id = #chk_mid djzc444_pd.mech_id run scoreboard players set #alive djzc444_pd.calc 1
execute if score #alive djzc444_pd.calc matches 0 at @s run function djzc444_pd:stratagem/entries/frv_m102/frv_explode
