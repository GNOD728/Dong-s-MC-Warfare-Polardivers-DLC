# 鹈鹕二号机长位每 tick 驱动（@s = 机长玩家）：
# 快乐恶魂原生 3D 飞行（WASD + 视角俯仰，自动悬停）+ 按住空格额外垂直拉升 (+6 m/s) + 舱内 100% 减伤 + 实时仪表盘 HUD
tag @s add pd_in_mech
tag @s add pd_in_pelican
effect give @s minecraft:resistance 2 4 true

# 同步归属与防空锁定信标阵营（CT/T）
scoreboard players operation @e[type=minecraft:happy_ghast,tag=pd_pelican_cur,limit=1] djzc444_pd.owner = @s djzc444_pd.uid
execute if entity @s[team=CT] run scoreboard players set @e[type=minecraft:happy_ghast,tag=pd_pelican_cur,limit=1] djzc444_pd.team 1
execute if entity @s[team=T] run scoreboard players set @e[type=minecraft:happy_ghast,tag=pd_pelican_cur,limit=1] djzc444_pd.team 2
execute if entity @s[team=CT] as @e[type=armor_stand,tag=pd_pelican_lock] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id run team join CT @s
execute if entity @s[team=T] as @e[type=armor_stand,tag=pd_pelican_lock] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id run team join T @s

# 空格：垂直起飞 / 爬升辅助（+0.30 格/tick = +6 m/s，上限 Y=125）
execute if predicate djzc444_pd:input_jump as @e[type=minecraft:happy_ghast,tag=pd_pelican_cur,limit=1] at @s if entity @s[y=..125] run tp @s ~ ~0.3 ~

# 每 5 tick 刷新机长仪表盘 HUD
execute if score #clock djzc444_pd.tick20 matches 0 run function djzc444_pd:stratagem/entries/pelican_transport/hud_prep
execute if score #clock djzc444_pd.tick20 matches 5 run function djzc444_pd:stratagem/entries/pelican_transport/hud_prep
execute if score #clock djzc444_pd.tick20 matches 10 run function djzc444_pd:stratagem/entries/pelican_transport/hud_prep
execute if score #clock djzc444_pd.tick20 matches 15 run function djzc444_pd:stratagem/entries/pelican_transport/hud_prep
