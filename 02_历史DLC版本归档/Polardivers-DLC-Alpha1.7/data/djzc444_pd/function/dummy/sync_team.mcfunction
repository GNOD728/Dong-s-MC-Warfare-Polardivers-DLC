# 每秒同步阵营：若召唤者切换了 CT/T 阵营，假人自动切换到相反阵营。
data modify storage djzc444_pd:dummy sync set value {owner:0}
execute store result storage djzc444_pd:dummy sync.owner int 1 run scoreboard players get @s djzc444_pd.owner
function djzc444_pd:dummy/sync_team_apply with storage djzc444_pd:dummy sync
