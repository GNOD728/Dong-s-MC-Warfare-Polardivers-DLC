# 递归生成 8 枚破片箭；每枚随机三轴初速度，基础伤害 15。
scoreboard players remove #frag djzc444_pd.const 1

summon minecraft:arrow ~ ~1.2 ~ {Tags:["pd_r36_frag","pd_r36_frag_new"],damage:15.0d,pickup:0b,crit:1b,life:80}
execute store result entity @e[tag=pd_r36_frag_new,limit=1] Motion[0] double 0.01 run random value -90..90
execute store result entity @e[tag=pd_r36_frag_new,limit=1] Motion[1] double 0.01 run random value 20..110
execute store result entity @e[tag=pd_r36_frag_new,limit=1] Motion[2] double 0.01 run random value -90..90
tag @e[tag=pd_r36_frag_new] remove pd_r36_frag_new

execute if score #frag djzc444_pd.const matches 1.. run function djzc444_pd:stratagem/entries/r36_eruptor/frag
