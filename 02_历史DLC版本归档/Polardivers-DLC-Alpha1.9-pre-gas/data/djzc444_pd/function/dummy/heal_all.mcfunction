scoreboard players reset @s djzc444_pd.dlc
execute as @e[type=husk,tag=pd_dummy,scores={djzc444_pd.hp_max=200}] run data modify entity @s Health set value 200.0f
execute as @e[type=husk,tag=pd_dummy,scores={djzc444_pd.hp_max=200}] run scoreboard players set @s djzc444_pd.hp_prev 2000
execute as @e[type=husk,tag=pd_dummy,scores={djzc444_pd.hp_max=200}] run data modify entity @s CustomName set value {text:"测试假人 200.0/200",color:"green"}
execute as @e[type=husk,tag=pd_dummy,scores={djzc444_pd.hp_max=20}] run data modify entity @s Health set value 20.0f
execute as @e[type=husk,tag=pd_dummy,scores={djzc444_pd.hp_max=20}] run scoreboard players set @s djzc444_pd.hp_prev 200
execute as @e[type=husk,tag=pd_dummy,scores={djzc444_pd.hp_max=20}] run data modify entity @s CustomName set value {text:"测试假人 20.0/20",color:"green"}
tellraw @s [{text:"▌ 测试假人 ",color:"gold"},{text:"已将全部测试假人恢复满血。",color:"green"}]
