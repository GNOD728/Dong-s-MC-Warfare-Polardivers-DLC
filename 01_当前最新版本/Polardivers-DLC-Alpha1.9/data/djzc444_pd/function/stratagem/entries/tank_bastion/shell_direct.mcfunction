# 宏函数：120mm 主炮直击结算（普通 90 伤 / 重甲 pd_is_heavy 120 伤，友伤+自伤开启）
$execute if entity @s[tag=!pd_is_heavy] if entity @a[scores={djzc444_pd.uid=$(owner)},team=CT] if entity @s[team=!CT] run damage @s 90 minecraft:explosion by @a[scores={djzc444_pd.uid=$(owner)},limit=1]
$execute if entity @s[tag=!pd_is_heavy] if entity @a[scores={djzc444_pd.uid=$(owner)},team=CT] if entity @s[team=CT] run damage @s 90 minecraft:explosion
$execute if entity @s[tag=!pd_is_heavy] if entity @a[scores={djzc444_pd.uid=$(owner)},team=T] if entity @s[team=!T] run damage @s 90 minecraft:explosion by @a[scores={djzc444_pd.uid=$(owner)},limit=1]
$execute if entity @s[tag=!pd_is_heavy] if entity @a[scores={djzc444_pd.uid=$(owner)},team=T] if entity @s[team=T] run damage @s 90 minecraft:explosion
$execute if entity @s[tag=!pd_is_heavy] if entity @a[scores={djzc444_pd.uid=$(owner)},team=] unless entity @s[scores={djzc444_pd.uid=$(owner)}] run damage @s 90 minecraft:explosion by @a[scores={djzc444_pd.uid=$(owner)},limit=1]
$execute if entity @s[tag=!pd_is_heavy] if entity @a[scores={djzc444_pd.uid=$(owner)},team=] if entity @s[scores={djzc444_pd.uid=$(owner)}] run damage @s 90 minecraft:explosion
$execute if entity @s[tag=!pd_is_heavy] unless entity @a[scores={djzc444_pd.uid=$(owner)}] run damage @s 90 minecraft:explosion

$execute if entity @s[tag=pd_is_heavy] if entity @a[scores={djzc444_pd.uid=$(owner)},team=CT] if entity @s[team=!CT] run damage @s 120 minecraft:explosion by @a[scores={djzc444_pd.uid=$(owner)},limit=1]
$execute if entity @s[tag=pd_is_heavy] if entity @a[scores={djzc444_pd.uid=$(owner)},team=CT] if entity @s[team=CT] run damage @s 120 minecraft:explosion
$execute if entity @s[tag=pd_is_heavy] if entity @a[scores={djzc444_pd.uid=$(owner)},team=T] if entity @s[team=!T] run damage @s 120 minecraft:explosion by @a[scores={djzc444_pd.uid=$(owner)},limit=1]
$execute if entity @s[tag=pd_is_heavy] if entity @a[scores={djzc444_pd.uid=$(owner)},team=T] if entity @s[team=T] run damage @s 120 minecraft:explosion
$execute if entity @s[tag=pd_is_heavy] if entity @a[scores={djzc444_pd.uid=$(owner)},team=] unless entity @s[scores={djzc444_pd.uid=$(owner)}] run damage @s 120 minecraft:explosion by @a[scores={djzc444_pd.uid=$(owner)},limit=1]
$execute if entity @s[tag=pd_is_heavy] if entity @a[scores={djzc444_pd.uid=$(owner)},team=] if entity @s[scores={djzc444_pd.uid=$(owner)}] run damage @s 120 minecraft:explosion
$execute if entity @s[tag=pd_is_heavy] unless entity @a[scores={djzc444_pd.uid=$(owner)}] run damage @s 120 minecraft:explosion
