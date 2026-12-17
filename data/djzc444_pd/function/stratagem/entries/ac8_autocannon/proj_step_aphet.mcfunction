# 穿甲高爆子步：橙红曳光弹，使用完整 3D 躯干碰撞盒（覆盖头/胸/腿）检测直击，绝不穿透实体！
tp @s ^ ^ ^1.0
execute at @s run particle minecraft:dust{color:[1.0,0.4,0.05],scale:0.8} ~ ~ ~ 0.03 0.03 0.03 0 1 force
execute at @s run particle minecraft:flame ~ ~ ~ 0.02 0.02 0.02 0.01 1 force
execute at @s unless block ~ ~ ~ #djzc444_pd:ray_pass run return run function djzc444_pd:stratagem/entries/ac8_autocannon/impact_aphet
execute at @s positioned ~-0.8 ~-1.8 ~-0.8 if entity @e[type=!#djzc444_pd:ray_ignore,dx=1.6,dy=2.1,dz=1.6] run return run function djzc444_pd:stratagem/entries/ac8_autocannon/impact_aphet
