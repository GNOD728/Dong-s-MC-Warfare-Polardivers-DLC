scoreboard players set #spawn_ok djzc444_pd.pve_calc 0
execute if score #bots djzc444_pd.pve matches 1 if entity @e[tag=pd_bot_deploy,team=T] store result score #drop djzc444_pd.pve_calc run random value 1..12
execute if score #bots djzc444_pd.pve matches 1 if score #drop djzc444_pd.pve_calc matches 1 as @e[tag=pd_bot_deploy,team=T,limit=1,sort=random] at @s unless entity @a[team=CT,distance=..12] run function djzc444_pd:pve/bot/deploy
execute if score #bots djzc444_pd.pve matches 1 if score #spawn_ok djzc444_pd.pve_calc matches 1 run return 1
execute if score #bots djzc444_pd.pve matches 1 run return run function djzc444_pd:pve/bot/roll
execute store result score #tmp_r djzc444_pd.pve_calc run random value 0..99
# 1=掠夺突击兵 2=三连火力手 3=斧刃狂战士 4=毒药支援兵 5=唤魔精英 6=重甲劫掠兽 7=袭击队长
scoreboard players set #mtype djzc444_pd.pve_calc 1

execute if score #tmp_r djzc444_pd.pve_calc matches 48..99 run scoreboard players set #mtype djzc444_pd.pve_calc 3
execute if score #diff djzc444_pd.pve matches 2.. if score #tmp_r djzc444_pd.pve_calc matches 78..85 run scoreboard players set #mtype djzc444_pd.pve_calc 2
execute if score #diff djzc444_pd.pve matches 3.. if score #tmp_r djzc444_pd.pve_calc matches 86..89 run scoreboard players set #mtype djzc444_pd.pve_calc 4
execute if score #diff djzc444_pd.pve matches 6.. if score #tmp_r djzc444_pd.pve_calc matches 90..91 run scoreboard players set #mtype djzc444_pd.pve_calc 5
execute if score #diff djzc444_pd.pve matches 6.. if score #tmp_r djzc444_pd.pve_calc matches 92..94 run scoreboard players set #mtype djzc444_pd.pve_calc 7
execute if score #diff djzc444_pd.pve matches 4..7 if score #tmp_r djzc444_pd.pve_calc matches 98..99 run scoreboard players set #mtype djzc444_pd.pve_calc 6
execute if score #diff djzc444_pd.pve matches 8.. if score #tmp_r djzc444_pd.pve_calc matches 95..99 run scoreboard players set #mtype djzc444_pd.pve_calc 6
# 召唤（带 pd_pve_new 临时标签，方便统一配置团队、属性与血量缩放）
execute if score #mtype djzc444_pd.pve_calc matches 1 store success score #spawn_ok djzc444_pd.pve_calc run summon minecraft:pillager ~ ~0.5 ~ {Tags:["pd_pve_mob","pd_pve_new","pd_pve_assault"],PersistenceRequired:1b,Team:"T",CustomName:{text:"掠夺突击兵",color:"gray"},equipment:{mainhand:{id:"minecraft:crossbow",count:1,components:{"minecraft:enchantments":{"minecraft:quick_charge":4}}}}}
execute if score #mtype djzc444_pd.pve_calc matches 2 store success score #spawn_ok djzc444_pd.pve_calc run summon minecraft:pillager ~ ~0.5 ~ {Tags:["pd_pve_mob","pd_pve_new","pd_pve_sanlian"],PersistenceRequired:1b,Team:"T",CustomName:{text:"三连火力手",color:"yellow"},equipment:{mainhand:{id:"minecraft:crossbow",count:1,components:{"minecraft:enchantments":{"minecraft:multishot":1,"minecraft:piercing":5,"minecraft:quick_charge":3}}}}}
execute if score #mtype djzc444_pd.pve_calc matches 3 store success score #spawn_ok djzc444_pd.pve_calc run summon minecraft:vindicator ~ ~0.5 ~ {Tags:["pd_pve_mob","pd_pve_new","pd_pve_berserk"],PersistenceRequired:1b,Team:"T",CustomName:{text:"斧刃狂战士",color:"red"},equipment:{mainhand:{id:"minecraft:iron_axe",count:1}}}
execute if score #mtype djzc444_pd.pve_calc matches 4 store success score #spawn_ok djzc444_pd.pve_calc run summon minecraft:witch ~ ~0.5 ~ {Tags:["pd_pve_mob","pd_pve_new","pd_pve_witch"],PersistenceRequired:1b,Team:"T",CustomName:{text:"毒药支援兵",color:"dark_purple"}}
execute if score #mtype djzc444_pd.pve_calc matches 5 store success score #spawn_ok djzc444_pd.pve_calc run summon minecraft:evoker ~ ~0.5 ~ {Tags:["pd_pve_mob","pd_pve_new","pd_pve_evoker"],PersistenceRequired:1b,Team:"T",CustomName:{text:"唤魔精英",color:"gold"}}
execute if score #mtype djzc444_pd.pve_calc matches 6 store success score #spawn_ok djzc444_pd.pve_calc run summon minecraft:ravager ~ ~0.5 ~ {Tags:["pd_pve_mob","pd_pve_new","pd_pve_heavy"],PersistenceRequired:1b,Team:"T",CustomName:{text:"重甲劫掠兽",color:"dark_red",bold:true}}
execute if score #mtype djzc444_pd.pve_calc matches 7 store success score #spawn_ok djzc444_pd.pve_calc run summon minecraft:vindicator ~ ~0.5 ~ {Tags:["pd_pve_mob","pd_pve_new","pd_pve_captain"],PersistenceRequired:1b,Team:"T",CustomName:{text:"袭击队长",color:"gold",bold:true},equipment:{mainhand:{id:"minecraft:netherite_axe",count:1},head:{id:"minecraft:white_banner",count:1}}}

execute as @e[tag=pd_pve_new,distance=..2,sort=nearest,limit=1] at @s run function djzc444_pd:pve/mob_init
