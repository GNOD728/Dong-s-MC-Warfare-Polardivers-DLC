scoreboard players set #mounted djzc444_pd.pve_calc 0
execute on vehicle if entity @s[tag=pd_bot] run scoreboard players set #mounted djzc444_pd.pve_calc 1
execute unless score #mounted djzc444_pd.pve_calc matches 1 run return run kill @s
