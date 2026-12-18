scoreboard players reset @s djzc444_pd.dlc
execute if score #enabled djzc444_pd.dlc matches 1 run tellraw @s [{text:"▌ 极地潜兵 ",color:"gold",bold:true},{text:"DLC 当前已处于「启用」状态（成员用书 → 选择兵种 → 极地潜兵）",color:"yellow"}]
execute if score #enabled djzc444_pd.dlc matches 1 run playsound minecraft:ui.button.click master @s ~ ~ ~ 0.6 1.2
execute if score #enabled djzc444_pd.dlc matches 1 run return 0
scoreboard players reset * djzc444_pd.rclick
scoreboard players set #enabled djzc444_pd.dlc 1
execute unless score api djzc.option matches 1 run tellraw @a [{text:"  ▶ ",color:"yellow"},{text:"已自动切换冬季战场至「扩展模式 (api=1)」以挂载极地潜兵界面",color:"gold"}]
scoreboard players set api djzc.option 1
function djzc444_pd:api/register
tellraw @a {text:"════════════════════════════════════════",color:"gold"}
tellraw @a [{text:"  ★ ",color:"yellow",bold:true},{text:"极地潜兵 DLC (1.0.7.1-1219-Alpha1.9) 已启用！",color:"gold",bold:true}]
tellraw @a [{text:"  ▶ ",color:"aqua"},{text:"打开「成员用书」→「选择兵种」→「极地潜兵」即可整备出击",color:"white"}]
tellraw @a {text:"════════════════════════════════════════",color:"gold"}
title @a actionbar [{text:"★ ",color:"yellow",bold:true},{text:"极地潜兵 DLC 已启用！",color:"gold",bold:true}]
playsound minecraft:ui.toast.challenge_complete master @a ~ ~ ~ 0.65 1.1
