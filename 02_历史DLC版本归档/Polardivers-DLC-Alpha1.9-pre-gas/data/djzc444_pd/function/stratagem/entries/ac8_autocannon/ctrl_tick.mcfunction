# 手持机炮时的左键切模式 / 右键开火捕获体管理（仅在手持机炮且未驾驶机甲时存在，切枪立刻销毁）
scoreboard players operation #ac_uid djzc444_pd.uid = @s djzc444_pd.uid

# 若未手持机炮或在驾驶机甲：清理个人捕获体并退出
execute unless predicate djzc444_pd:holding_ac as @e[type=interaction,tag=pd_ac_ctrl] if score @s djzc444_pd.owner = #ac_uid djzc444_pd.uid run kill @s
execute if entity @s[tag=pd_in_mech] as @e[type=interaction,tag=pd_ac_ctrl] if score @s djzc444_pd.owner = #ac_uid djzc444_pd.uid run kill @s
execute unless predicate djzc444_pd:holding_ac run return 0
execute if entity @s[tag=pd_in_mech] run return 0

# 确保该玩家拥有专属交互捕获体
tag @s remove pd_has_ac_ctrl
execute as @e[type=interaction,tag=pd_ac_ctrl] if score @s djzc444_pd.owner = #ac_uid djzc444_pd.uid run tag @a[scores={djzc444_pd.uid=1..},tag=pd_diver] add pd_has_ac_ctrl_tmp
tag @a remove pd_has_ac_ctrl_tmp
tag @s add pd_ac_owner_cur
execute as @e[type=interaction,tag=pd_ac_ctrl] if score @s djzc444_pd.owner = #ac_uid djzc444_pd.uid run tag @a[tag=pd_ac_owner_cur,limit=1] add pd_has_ac_ctrl
execute if entity @s[tag=!pd_has_ac_ctrl] anchored eyes positioned ^ ^ ^1.5 run summon minecraft:interaction ~ ~-0.4 ~ {Tags:["pd_ac_ctrl","pd_ac_ctrl_new"],width:0.8f,height:0.8f,response:0b}
execute if entity @s[tag=!pd_has_ac_ctrl] run scoreboard players operation @e[type=interaction,tag=pd_ac_ctrl_new,limit=1] djzc444_pd.owner = @s djzc444_pd.uid
tag @e[type=interaction,tag=pd_ac_ctrl_new] remove pd_ac_ctrl_new

# 同步位置到视眼前方 1.5 格
execute anchored eyes positioned ^ ^ ^1.5 as @e[type=interaction,tag=pd_ac_ctrl] if score @s djzc444_pd.owner = #ac_uid djzc444_pd.uid run tp @s ~ ~-0.4 ~

# 检测左键 (attack → 切换 穿甲高爆/高射空爆) 与右键 (interaction → 开火)
tag @s remove pd_ac_ltrig
tag @s remove pd_ac_rtrig
execute as @e[type=interaction,tag=pd_ac_ctrl] if score @s djzc444_pd.owner = #ac_uid djzc444_pd.uid if data entity @s attack run tag @a[tag=pd_ac_owner_cur,limit=1] add pd_ac_ltrig
execute as @e[type=interaction,tag=pd_ac_ctrl] if score @s djzc444_pd.owner = #ac_uid djzc444_pd.uid if data entity @s attack run data remove entity @s attack
execute as @e[type=interaction,tag=pd_ac_ctrl] if score @s djzc444_pd.owner = #ac_uid djzc444_pd.uid if data entity @s interaction run tag @a[tag=pd_ac_owner_cur,limit=1] add pd_ac_rtrig
execute as @e[type=interaction,tag=pd_ac_ctrl] if score @s djzc444_pd.owner = #ac_uid djzc444_pd.uid if data entity @s interaction run data remove entity @s interaction

execute if entity @s[tag=pd_ac_ltrig] run function djzc444_pd:stratagem/entries/ac8_autocannon/toggle_mode
execute if entity @s[tag=pd_ac_rtrig] run function djzc444_pd:stratagem/entries/ac8_autocannon/fire

tag @s remove pd_ac_ltrig
tag @s remove pd_ac_rtrig
tag @s remove pd_has_ac_ctrl
tag @s remove pd_ac_owner_cur
