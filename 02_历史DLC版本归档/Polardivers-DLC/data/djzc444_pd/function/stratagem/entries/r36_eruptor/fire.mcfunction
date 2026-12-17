# R-36 开火：只处理主手持有爆裂铳时的弩射击。
execute unless items entity @s weapon.mainhand *[minecraft:custom_data~{tags:["pd_wea_eruptor"]}] run return 0

tag @e[tag=pd_proj_new] remove pd_proj_new
tag @e[type=firework_rocket,nbt={FireworksItem:{components:{"minecraft:custom_data":{tags:["pd_ammo_eruptor"]}}}},distance=..16,sort=nearest,limit=1] add pd_proj_new
# 兼容：若组件在发射时被剥离，退化为 2 格内最近的烟花火箭。
execute unless entity @e[tag=pd_proj_new] run tag @e[type=firework_rocket,distance=..2,sort=nearest,limit=1] add pd_proj_new
execute if entity @e[tag=pd_proj_new] run function djzc444_pd:stratagem/projectile/attach_r36
