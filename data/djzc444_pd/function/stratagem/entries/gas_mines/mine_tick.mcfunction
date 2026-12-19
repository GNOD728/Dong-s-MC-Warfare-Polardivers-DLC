# 毒气地雷每 tick 检测：
# 1) 1 HP 隐身受击体被任何武器/射线/箭矢/爆炸/近战打掉 → 立即提前引爆！
# 2) 1.5s 安全激活后，任何非旁观实体进入 1.6 格内 → 立即踩爆！
# 3) 对局中永久驻留不自动消失，直到被引爆、管理员清理或对局结束重开 (cleanup)。
scoreboard players operation #cur_pid djzc444_pd.pid = @s djzc444_pd.pid

tag @s add pd_gm_cur
tag @s remove pd_gm_hb_ok
execute as @e[type=slime,tag=pd_gm_hb] if score @s djzc444_pd.pid = #cur_pid djzc444_pd.pid run effect give @s minecraft:invisibility 5 0 true
execute as @e[type=slime,tag=pd_gm_hb] if score @s djzc444_pd.pid = #cur_pid djzc444_pd.pid run tag @e[type=marker,tag=pd_gm_cur,limit=1] add pd_gm_hb_ok
tag @s remove pd_gm_cur
execute if entity @s[tag=!pd_gm_hb_ok] run advancement grant @p[distance=..48,gamemode=!spectator] only djzc444_pd:polardivers/who_stepped_mine
execute if entity @s[tag=!pd_gm_hb_ok] run return run function djzc444_pd:stratagem/entries/gas_mines/detonate_mine
tag @s remove pd_gm_hb_ok

execute if score @s djzc444_pd.fuse matches 1.. run scoreboard players remove @s djzc444_pd.fuse 1
execute if score @s djzc444_pd.fuse matches 0 if score #clock djzc444_pd.tick20 matches 0 run particle minecraft:dust{color:[0.6,1.0,0.05],scale:0.75} ~ ~0.25 ~ 0.05 0.05 0.05 0 1 force

# 实体碰撞/踩踏触发（排除地雷自身受击体）
execute if score @s djzc444_pd.fuse matches 0 if entity @e[type=!#djzc444_pd:ray_ignore,tag=!pd_gm_hb,distance=..1.6] run return run function djzc444_pd:stratagem/entries/gas_mines/detonate_mine
