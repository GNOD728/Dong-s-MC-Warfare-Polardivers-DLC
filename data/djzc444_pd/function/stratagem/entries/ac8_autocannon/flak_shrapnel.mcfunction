# 16 枚 3D 球形高射破片箭（8 枚水平 + 4 枚斜上 35° + 4 枚斜下 35°，单枚伤害提升至 20，略向外偏移防卡墙，NoGravity 直射，30 tick 清理）。
kill @e[tag=pd_r36_frag_new]
summon minecraft:arrow ~0.35 ~0.2 ~ {Tags:["pd_r36_frag","pd_r36_frag_new"],NoGravity:1b,damage:20.0d,pickup:0b,crit:1b,Motion:[2.2d,0.0d,0.0d]}
summon minecraft:arrow ~-0.35 ~0.2 ~ {Tags:["pd_r36_frag","pd_r36_frag_new"],NoGravity:1b,damage:20.0d,pickup:0b,crit:1b,Motion:[-2.2d,0.0d,0.0d]}
summon minecraft:arrow ~ ~0.2 ~0.35 {Tags:["pd_r36_frag","pd_r36_frag_new"],NoGravity:1b,damage:20.0d,pickup:0b,crit:1b,Motion:[0.0d,0.0d,2.2d]}
summon minecraft:arrow ~ ~0.2 ~-0.35 {Tags:["pd_r36_frag","pd_r36_frag_new"],NoGravity:1b,damage:20.0d,pickup:0b,crit:1b,Motion:[0.0d,0.0d,-2.2d]}
summon minecraft:arrow ~0.25 ~0.2 ~0.25 {Tags:["pd_r36_frag","pd_r36_frag_new"],NoGravity:1b,damage:20.0d,pickup:0b,crit:1b,Motion:[1.55d,0.0d,1.55d]}
summon minecraft:arrow ~-0.25 ~0.2 ~0.25 {Tags:["pd_r36_frag","pd_r36_frag_new"],NoGravity:1b,damage:20.0d,pickup:0b,crit:1b,Motion:[-1.55d,0.0d,1.55d]}
summon minecraft:arrow ~0.25 ~0.2 ~-0.25 {Tags:["pd_r36_frag","pd_r36_frag_new"],NoGravity:1b,damage:20.0d,pickup:0b,crit:1b,Motion:[1.55d,0.0d,-1.55d]}
summon minecraft:arrow ~-0.25 ~0.2 ~-0.25 {Tags:["pd_r36_frag","pd_r36_frag_new"],NoGravity:1b,damage:20.0d,pickup:0b,crit:1b,Motion:[-1.55d,0.0d,-1.55d]}

summon minecraft:arrow ~0.25 ~0.45 ~0.25 {Tags:["pd_r36_frag","pd_r36_frag_new"],NoGravity:1b,damage:20.0d,pickup:0b,crit:1b,Motion:[1.4d,1.25d,1.4d]}
summon minecraft:arrow ~-0.25 ~0.45 ~0.25 {Tags:["pd_r36_frag","pd_r36_frag_new"],NoGravity:1b,damage:20.0d,pickup:0b,crit:1b,Motion:[-1.4d,1.25d,1.4d]}
summon minecraft:arrow ~0.25 ~0.45 ~-0.25 {Tags:["pd_r36_frag","pd_r36_frag_new"],NoGravity:1b,damage:20.0d,pickup:0b,crit:1b,Motion:[1.4d,1.25d,-1.4d]}
summon minecraft:arrow ~-0.25 ~0.45 ~-0.25 {Tags:["pd_r36_frag","pd_r36_frag_new"],NoGravity:1b,damage:20.0d,pickup:0b,crit:1b,Motion:[-1.4d,1.25d,-1.4d]}

summon minecraft:arrow ~0.25 ~0.1 ~0.25 {Tags:["pd_r36_frag","pd_r36_frag_new"],NoGravity:1b,damage:20.0d,pickup:0b,crit:1b,Motion:[1.4d,-1.25d,1.4d]}
summon minecraft:arrow ~-0.25 ~0.1 ~0.25 {Tags:["pd_r36_frag","pd_r36_frag_new"],NoGravity:1b,damage:20.0d,pickup:0b,crit:1b,Motion:[-1.4d,-1.25d,1.4d]}
summon minecraft:arrow ~0.25 ~0.1 ~-0.25 {Tags:["pd_r36_frag","pd_r36_frag_new"],NoGravity:1b,damage:20.0d,pickup:0b,crit:1b,Motion:[1.4d,-1.25d,-1.4d]}
summon minecraft:arrow ~-0.25 ~0.1 ~-0.25 {Tags:["pd_r36_frag","pd_r36_frag_new"],NoGravity:1b,damage:20.0d,pickup:0b,crit:1b,Motion:[-1.4d,-1.25d,-1.4d]}

scoreboard players set @e[type=arrow,tag=pd_r36_frag_new] djzc444_pd.life 30
tag @e[type=arrow,tag=pd_r36_frag_new] remove pd_r36_frag_new
