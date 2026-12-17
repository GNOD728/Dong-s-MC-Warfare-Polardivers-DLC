# 确保该玩家拥有当前代次的个人 BossBar。
# 代次机制用于处理服务器重启/重载后 BossBar 消失、但玩家 tag 仍存在的问题。
execute if entity @s[tag=pd_hud] if score @s djzc444_pd.hud_gen = #hud_gen djzc444_pd.hud_gen run return 0
function djzc444_pd:stratagem/hud/create
