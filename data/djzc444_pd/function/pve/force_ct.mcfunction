# 强制将玩家编入 CT 阵营并同步护甲/盾牌
team join CT @s
tellraw @s [{text:"▌ 极地潜兵 PVE ",color:"gold",bold:true},{text:"防守模式下玩家统一编入 CT 阵营，已自动为您切换！",color:"aqua"}]
function djzc444:game/lib_armor_sync
