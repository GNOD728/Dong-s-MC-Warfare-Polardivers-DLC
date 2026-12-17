# 宏函数：飞鹰爆炸伤害。
# 参数：owner（投掷者 uid）
# 以落点为中心向下 1 格、水平 ±3 格取 6×6×4 的判定盒。
$execute positioned ~-3 ~-1 ~-3 if entity @a[scores={djzc444_pd.uid=$(owner)}] run damage @e[type=!minecraft:marker,type=!minecraft:block_display,type=!minecraft:item,type=!minecraft:experience_orb,type=!minecraft:arrow,type=!minecraft:snowball,type=!minecraft:egg,type=!minecraft:firework_rocket,dx=6,dy=4,dz=6] 60 minecraft:explosion by @a[scores={djzc444_pd.uid=$(owner)},limit=1]
$execute positioned ~-3 ~-1 ~-3 unless entity @a[scores={djzc444_pd.uid=$(owner)}] run damage @e[type=!minecraft:marker,type=!minecraft:block_display,type=!minecraft:item,type=!minecraft:experience_orb,type=!minecraft:arrow,type=!minecraft:snowball,type=!minecraft:egg,type=!minecraft:firework_rocket,dx=6,dy=4,dz=6] 60 minecraft:explosion
