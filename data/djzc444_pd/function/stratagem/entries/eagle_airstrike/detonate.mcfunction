# 飞鹰空袭起爆：按玩家投掷朝向横向扫射（20×12×6），3 波共 9 枚大型烟花连环爆炸 + 45 伤（不分敌我），扫射完毕收起红柱。
data modify storage djzc444_pd:stratagem combat set value {owner:0}
execute store result storage djzc444_pd:stratagem combat.owner int 1 run scoreboard players get @s djzc444_pd.owner

# 结算整片 20×12×6（orient=1 东西横扫）或 12×20×6（orient=2 南北横扫）45 点爆炸伤害
execute if score @s djzc444_pd.orient matches 1 run function djzc444_pd:stratagem/entries/eagle_airstrike/blast_ew with storage djzc444_pd:stratagem combat
execute if score @s djzc444_pd.orient matches 2 run function djzc444_pd:stratagem/entries/eagle_airstrike/blast_ns with storage djzc444_pd:stratagem combat

# 生成波次驱动 marker，依次引爆 3 波烟花并在第 3 波结束后熄灭红色信标柱
kill @e[tag=pd_airstrike_wave_new]
summon minecraft:marker ~ ~ ~ {Tags:["pd_airstrike_wave","pd_airstrike_wave_new"]}
scoreboard players operation @e[tag=pd_airstrike_wave_new,limit=1] djzc444_pd.pid = @s djzc444_pd.pid
scoreboard players operation @e[tag=pd_airstrike_wave_new,limit=1] djzc444_pd.orient = @s djzc444_pd.orient
scoreboard players set @e[tag=pd_airstrike_wave_new,limit=1] djzc444_pd.fuse 10
tag @e[tag=pd_airstrike_wave_new] remove pd_airstrike_wave_new

kill @s
