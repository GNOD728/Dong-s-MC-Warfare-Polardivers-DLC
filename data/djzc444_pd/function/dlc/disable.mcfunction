scoreboard players reset @s djzc444_pd.dlc
execute if score #enabled djzc444_pd.dlc matches 0 run tellraw @s [{text:"▌ 极地潜兵 ",color:"gold",bold:true},{text:"DLC 当前已处于「关闭」状态（原版冬战模式）",color:"gray"}]
execute if score #enabled djzc444_pd.dlc matches 0 run playsound minecraft:ui.button.click master @s ~ ~ ~ 0.6 0.9
execute if score #enabled djzc444_pd.dlc matches 0 run return 0
function djzc444_pd:cleanup
execute as @a[tag=pd_diver] run function djzc444_pd:class/leave
scoreboard players set #enabled djzc444_pd.dlc 0
function djzc444_pd:api/register
tellraw @a {text:"════════════════════════════════════════",color:"gray"}
tellraw @a [{text:"  ▌ ",color:"gray",bold:true},{text:"已关闭极地潜兵 DLC，恢复为原版冬季战场。",color:"yellow"}]
tellraw @a {text:"════════════════════════════════════════",color:"gray"}
title @a actionbar [{text:"▌ ",color:"gray"},{text:"已切换至原版冬季战场",color:"yellow"}]
playsound minecraft:ui.button.click master @a ~ ~ ~ 0.7 0.8
