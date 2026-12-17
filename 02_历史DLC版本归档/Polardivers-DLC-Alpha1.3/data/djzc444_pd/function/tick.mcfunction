execute as @a[scores={djzc444_pd.dlc=1}] run function djzc444_pd:dlc/enable
execute as @a[scores={djzc444_pd.dlc=2}] run function djzc444_pd:dlc/disable
scoreboard players reset @a[scores={djzc444_pd.dlc=..-1}] djzc444_pd.dlc
scoreboard players reset @a[scores={djzc444_pd.dlc=3..}] djzc444_pd.dlc
scoreboard players enable @a djzc444_pd.dlc
execute unless score #enabled djzc444_pd.dlc matches 1 run return 0
execute if score #game djzc444_pd.flow_prev matches -2147483648.. unless score #game djzc444_pd.flow_prev = game djzc.gameflow run function djzc444_pd:cleanup
scoreboard players operation #game djzc444_pd.flow_prev = game djzc.gameflow
execute as @a unless score @s djzc444_pd.uid matches 1.. run function djzc444_pd:class/uid
execute as @a[tag=pd_diver] run function djzc444_pd:class/check_role
execute as @a[tag=pd_diver,tag=!GF] run function djzc444_pd:class/leave
execute as @a[scores={djzc444_pd.death=1..}] run function djzc444_pd:class/death
execute as @a[scores={djzc444_pd.ui=..-1}] run scoreboard players reset @s djzc444_pd.ui
execute as @a[scores={djzc444_pd.ui=1..}] at @s run function djzc444_pd:class/select
scoreboard players enable @a djzc444_pd.ui
scoreboard players remove @a[scores={djzc444_pd.lib_cd=1..}] djzc444_pd.lib_cd 1
scoreboard players remove @a[scores={djzc444_pd.lib_burst=1..}] djzc444_pd.lib_burst 1
execute as @a[tag=pd_diver,gamemode=!spectator,scores={djzc444_pd.lib_burst=0,djzc444_pd.lib_ammo=1..},predicate=djzc444_pd:holding_liberator] at @s run function djzc444_pd:weapon/liberator_fire
scoreboard players set @a[scores={djzc444_pd.lib_burst=0}] djzc444_pd.lib_burst -1
execute as @a[tag=pd_diver,gamemode=!spectator,scores={djzc444_pd.rclick=1..,djzc444_pd.lib_ammo=0},predicate=djzc444_pd:holding_liberator] at @s run playsound minecraft:block.dispenser.fail player @s ~ ~ ~ 1 1
execute as @a[tag=pd_diver,gamemode=!spectator,scores={djzc444_pd.rclick=1..,djzc444_pd.lib_ammo=0},predicate=djzc444_pd:holding_liberator] at @s run title @s actionbar {text:"AR-23 解放者 弹药耗尽 (0/180)",color:"red"}
execute as @a[tag=pd_diver,gamemode=!spectator,scores={djzc444_pd.rclick=1..,djzc444_pd.lib_ammo=1..,djzc444_pd.lib_cd=0},predicate=djzc444_pd:holding_liberator] at @s run function djzc444_pd:weapon/liberator_trigger
scoreboard players reset @a[scores={djzc444_pd.rclick=1..}] djzc444_pd.rclick
effect give @a[tag=pd_diver,scores={djzc444_pd.armor=1}] minecraft:speed 1 0 true
effect give @a[tag=pd_diver,scores={djzc444_pd.armor=3}] minecraft:slowness 1 0 true
scoreboard players remove @a[scores={djzc444_pd.drop_invul=1..}] djzc444_pd.drop_invul 1
execute as @a[tag=pd_dropping] at @s run function djzc444_pd:drop/tick
function djzc444_pd:stratagem/tick
scoreboard players add #clock djzc444_pd.tick20 1
execute if score #clock djzc444_pd.tick20 matches 20.. run function djzc444_pd:second
