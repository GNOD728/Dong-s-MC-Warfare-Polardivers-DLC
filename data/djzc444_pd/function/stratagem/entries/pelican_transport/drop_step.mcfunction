# 鹈鹕-1 垂直降落进场（从信标上方 22 格以 0.5/tick 降至贴地）
execute if block ~ ~-0.6 ~ #minecraft:replaceable run tp @s ~ ~-0.5 ~
scoreboard players remove @s djzc444_pd.fuse 1
execute if score #clock djzc444_pd.tick20 matches 0 run particle minecraft:cloud ~ ~-1.5 ~ 3.5 0.3 3.5 0.08 18 force
execute unless block ~ ~-0.6 ~ #minecraft:replaceable run scoreboard players set @s djzc444_pd.fuse 0
execute if score @s djzc444_pd.fuse matches ..0 run tag @s remove pd_pelican_fly_dropping
execute if score @s djzc444_pd.fuse matches ..0 run playsound minecraft:block.anvil.land master @a[distance=..48] ~ ~ ~ 0.65 0.6
execute if score @s djzc444_pd.fuse matches ..0 run title @a[distance=..28] actionbar [{text:"▌ 鹈鹕二号 ",color:"aqua",bold:true},{text:"已着陆，机头全向右键登驾 · 后舱门已开启！",color:"green"}]