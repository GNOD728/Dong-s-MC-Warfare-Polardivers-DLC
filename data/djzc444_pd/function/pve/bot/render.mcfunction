scoreboard players set #skin_clock djzc444_pd.pve_calc 0
execute as @e[tag=pd_bot] at @s if entity @a[distance=..100] run function djzc444_pd:pve/bot/animate
scoreboard players add #sweep djzc444_pd.pve_calc 1
execute if score #sweep djzc444_pd.pve_calc matches 4.. as @e[type=item_display,tag=pd_bot_skin] run function djzc444_pd:pve/bot/skin
execute if score #sweep djzc444_pd.pve_calc matches 4.. run scoreboard players set #sweep djzc444_pd.pve_calc 0
