# 16 枚 3D 球形高射破片箭（8 枚水平 + 4 枚斜上 35° + 4 枚斜下 35°，单枚 15 伤，NoGravity 直射，25 tick 清理）。
kill @e[tag=pd_r36_frag_new]
summon minecraft:arrow ~ ~ ~ {Tags:["pd_r36_frag","pd_r36_frag_new"],NoGravity:1b,damage:15.0d,pickup:0b,crit:1b,Motion:[2.2d,0.0d,0.0d]}
summon minecraft:arrow ~ ~ ~ {Tags:["pd_r36_frag","pd_r36_frag_new"],NoGravity:1b,damage:15.0d,pickup:0b,crit:1b,Motion:[-2.2d,0.0d,0.0d]}
summon minecraft:arrow ~ ~ ~ {Tags:["pd_r36_frag","pd_r36_frag_new"],NoGravity:1b,damage:15.0d,pickup:0b,crit:1b,Motion:[0.0d,0.0d,2.2d]}
summon minecraft:arrow ~ ~ ~ {Tags:["pd_r36_frag","pd_r36_frag_new"],NoGravity:1b,damage:15.0d,pickup:0b,crit:1b,Motion:[0.0d,0.0d,-2.2d]}
summon minecraft:arrow ~ ~ ~ {Tags:["pd_r36_frag","pd_r36_frag_new"],NoGravity:1b,damage:15.0d,pickup:0b,crit:1b,Motion:[1.55d,0.0d,1.55d]}
summon minecraft:arrow ~ ~ ~ {Tags:["pd_r36_frag","pd_r36_frag_new"],NoGravity:1b,damage:15.0d,pickup:0b,crit:1b,Motion:[-1.55d,0.0d,1.55d]}
summon minecraft:arrow ~ ~ ~ {Tags:["pd_r36_frag","pd_r36_frag_new"],NoGravity:1b,damage:15.0d,pickup:0b,crit:1b,Motion:[1.55d,0.0d,-1.55d]}
summon minecraft:arrow ~ ~ ~ {Tags:["pd_r36_frag","pd_r36_frag_new"],NoGravity:1b,damage:15.0d,pickup:0b,crit:1b,Motion:[-1.55d,0.0d,-1.55d]}

summon minecraft:arrow ~ ~ ~ {Tags:["pd_r36_frag","pd_r36_frag_new"],NoGravity:1b,damage:15.0d,pickup:0b,crit:1b,Motion:[1.4d,1.25d,1.4d]}
summon minecraft:arrow ~ ~ ~ {Tags:["pd_r36_frag","pd_r36_frag_new"],NoGravity:1b,damage:15.0d,pickup:0b,crit:1b,Motion:[-1.4d,1.25d,1.4d]}
summon minecraft:arrow ~ ~ ~ {Tags:["pd_r36_frag","pd_r36_frag_new"],NoGravity:1b,damage:15.0d,pickup:0b,crit:1b,Motion:[1.4d,1.25d,-1.4d]}
summon minecraft:arrow ~ ~ ~ {Tags:["pd_r36_frag","pd_r36_frag_new"],NoGravity:1b,damage:15.0d,pickup:0b,crit:1b,Motion:[-1.4d,1.25d,-1.4d]}

summon minecraft:arrow ~ ~ ~ {Tags:["pd_r36_frag","pd_r36_frag_new"],NoGravity:1b,damage:15.0d,pickup:0b,crit:1b,Motion:[1.4d,-1.25d,1.4d]}
summon minecraft:arrow ~ ~ ~ {Tags:["pd_r36_frag","pd_r36_frag_new"],NoGravity:1b,damage:15.0d,pickup:0b,crit:1b,Motion:[-1.4d,-1.25d,1.4d]}
summon minecraft:arrow ~ ~ ~ {Tags:["pd_r36_frag","pd_r36_frag_new"],NoGravity:1b,damage:15.0d,pickup:0b,crit:1b,Motion:[1.4d,-1.25d,-1.4d]}
summon minecraft:arrow ~ ~ ~ {Tags:["pd_r36_frag","pd_r36_frag_new"],NoGravity:1b,damage:15.0d,pickup:0b,crit:1b,Motion:[-1.4d,-1.25d,-1.4d]}

scoreboard players set @e[type=arrow,tag=pd_r36_frag_new] djzc444_pd.life 25
tag @e[type=arrow,tag=pd_r36_frag_new] remove pd_r36_frag_new
