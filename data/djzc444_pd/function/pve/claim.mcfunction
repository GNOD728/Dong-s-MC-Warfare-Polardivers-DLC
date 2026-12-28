# 仅保持冬季战场进攻走廊加载，记录本局成功增加的区块
execute unless data storage djzc444_pd:pve chunks run data modify storage djzc444_pd:pve chunks set value []
scoreboard players set #x djzc444_pd.pve_calc -480
function djzc444_pd:pve/claim_row
