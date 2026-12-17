# 宏函数：根据召唤者 $(owner) 当前阵营自动将假人切到相反阵营。
$execute if entity @a[scores={djzc444_pd.uid=$(owner)},team=CT] unless entity @s[team=T] run team join T @s
$execute if entity @a[scores={djzc444_pd.uid=$(owner)},team=T] unless entity @s[team=CT] run team join CT @s
