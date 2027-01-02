scoreboard players set #carry djzc444_pd.pve_calc 90
# 启动 PVE 防守模式对局
kill @e[tag=pd_bot_skin]
kill @e[tag=pd_pve_mob]
function djzc444_pd:pve/bait_sync
function djzc444_pd:pve/diff_table
function djzc444_pd:pve/claim

# 保底初始化四个点位的占点计分板（与宿主 x_point.mcfunction 一致，1.0.7.2-RC1 迁至 djzc.point）
execute unless score T_A djzc.point matches 1000..1050 run scoreboard players set T_A djzc.point 1040
execute unless score T_B djzc.point matches 1000..1050 run scoreboard players set T_B djzc.point 1040
execute unless score T_C djzc.point matches 1000..1050 run scoreboard players set T_C djzc.point 1040
execute unless score T_D djzc.point matches 1000..1050 run scoreboard players set T_D djzc.point 1040
execute unless score T_SA djzc.point matches 1..60 run scoreboard players set T_SA djzc.point 60
execute unless score T_SB djzc.point matches 1..60 run scoreboard players set T_SB djzc.point 60
execute unless score T_SC djzc.point matches 1..60 run scoreboard players set T_SC djzc.point 60
execute unless score T_SD djzc.point matches 1..60 run scoreboard players set T_SD djzc.point 60

# 强制全部玩家转入 CT 阵营并同步装备
execute as @a[team=T] run function djzc444_pd:pve/force_ct

scoreboard players set #running djzc444_pd.pve 1
scoreboard players set #wave djzc444_pd.pve 1
scoreboard players set #wave_state djzc444_pd.pve 1
scoreboard players operation #wave_rem djzc444_pd.pve = #duration djzc444_pd.pve
scoreboard players set #spawn_cd djzc444_pd.pve 1
scoreboard players set #interm djzc444_pd.pve 0
scoreboard players set #spawn_idx djzc444_pd.pve 0

# 每局清空六处启动器进度
scoreboard players set #C1 djzc444_pd.pve 0
scoreboard players set #C2 djzc444_pd.pve 0
scoreboard players set #C3 djzc444_pd.pve 0
scoreboard players set #D1 djzc444_pd.pve 0
scoreboard players set #D2 djzc444_pd.pve 0
scoreboard players set #D3 djzc444_pd.pve 0
scoreboard players set #wave_alive djzc444_pd.pve 0
function djzc444_pd:pve/ai_steer

bossbar set djzc444_pd:pve_wave visible true
bossbar set djzc444_pd:pve_wave players @a
bossbar set djzc444_pd:pve_wave value 100
function djzc444_pd:pve/bossbar_refresh

execute as @a at @s run playsound minecraft:event.raid.horn master @s ~ ~ ~ 1.0 0.9
title @a title {text:"PVE 防守模式开始",color:"gold",bold:true}
title @a subtitle {text:"敌军正从敌方出生点涌入，坚守至倒计时结束！",color:"red"}
tellraw @a [{text:"▌ 极地潜兵 PVE ",color:"gold",bold:true},{text:"防守模式已启动！",color:"green"},{text:" 当前难度：",color:"gray"},{score:{name:"#diff",objective:"djzc444_pd.pve"},color:"red",bold:true},{text:" / 10 ｜ 所有玩家已编入 CT 阵营。",color:"gray"}]
