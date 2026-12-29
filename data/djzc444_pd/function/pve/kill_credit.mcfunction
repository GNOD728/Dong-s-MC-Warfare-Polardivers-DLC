advancement revoke @s only djzc444_pd:pve_kill
execute unless entity @s[team=CT,gamemode=!spectator] run return 0
execute unless score #enabled djzc444_pd.pve matches 1 run return 0
execute unless score #running djzc444_pd.pve matches 1 run return 0
execute unless score game djzc.gameflow matches 1 run return 0
execute unless score map djzc.map matches 1 run return 0
function djzc444:score/kill_normal
scoreboard players add @s djzc.count_kill 1
scoreboard players set @s djzc444_pd.pve_msg 16
