# 孤儿检测：当主体 850 HP 机甲被摧毁时，由对应交互体触发机甲殉爆并清理全部残留模型与四肢受击体。
scoreboard players operation #chk_mid djzc444_pd.mech_id = @s djzc444_pd.mech_id
tag @s add pd_ctrl_chk
tag @s remove pd_mech_alive
execute as @e[type=horse,tag=pd_mech] if score @s djzc444_pd.mech_id = #chk_mid djzc444_pd.mech_id run tag @e[type=interaction,tag=pd_ctrl_chk,limit=1] add pd_mech_alive
tag @s remove pd_ctrl_chk
execute if entity @s[tag=!pd_mech_alive] run function djzc444_pd:stratagem/entries/mech_emancipator/mech_explode
tag @s remove pd_mech_alive
