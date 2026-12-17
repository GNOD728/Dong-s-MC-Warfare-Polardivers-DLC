# 递归生成 12 枚高速直射破片箭：无重力、15 伤、不可拾取、40 tick 后强制清除。
scoreboard players remove #frag djzc444_pd.const 1

kill @e[tag=pd_r36_frag_new]
summon minecraft:arrow ~ ~1 ~ {Tags:["pd_r36_frag","pd_r36_frag_new"],NoGravity:1b,damage:15.0d,pickup:0b,crit:1b}
scoreboard players set @e[tag=pd_r36_frag_new,limit=1] djzc444_pd.life 40

# 12 枚破片各占一个 30° 扇区（保证 360° 覆盖），再随机偏 0° 或 15°，形成随机散射。
scoreboard players operation #idx djzc444_pd.calc = #frag djzc444_pd.const
scoreboard players operation #idx djzc444_pd.calc += #idx djzc444_pd.calc
execute store result score #rnd djzc444_pd.calc run random value 0..1
scoreboard players operation #idx djzc444_pd.calc += #rnd djzc444_pd.calc
execute store result storage djzc444_pd:stratagem frag.idx int 1 run scoreboard players get #idx djzc444_pd.calc
function djzc444_pd:stratagem/entries/r36_eruptor/frag_motion with storage djzc444_pd:stratagem frag

tag @e[tag=pd_r36_frag_new] remove pd_r36_frag_new

execute if score #frag djzc444_pd.const matches 1.. run function djzc444_pd:stratagem/entries/r36_eruptor/frag
