# R-36 开火：只处理主手持有爆裂铳时的弩射击。
execute unless items entity @s weapon.mainhand *[minecraft:custom_data~{tags:["pd_wea_eruptor"]}] run return 0

tag @e[tag=pd_proj_new] remove pd_proj_new
tag @e[type=firework_rocket,tag=!pd_r36_tracked,nbt={FireworksItem:{components:{"minecraft:custom_data":{tags:["pd_ammo_eruptor"]}}}},distance=..16,sort=nearest,limit=1] add pd_proj_new
# 兼容：组件在发射瞬间被剥离时，退化为 3 格内最近的未追踪烟花火箭。
execute unless entity @e[tag=pd_proj_new] run tag @e[type=firework_rocket,tag=!pd_r36_tracked,distance=..3,sort=nearest,limit=1] add pd_proj_new
execute if entity @e[tag=pd_proj_new] run function djzc444_pd:stratagem/projectile/attach_r36
scoreboard players set #rc_lvl djzc444_pd.calc 3
function djzc444_pd:weapon/recoil_apply
# Debug 模式下发射后自动补回 1 发母弹，实现无限备弹
execute if score debug djzc.option matches 1 run give @s minecraft:firework_rocket[minecraft:custom_name={text:"R-36 母弹",color:"aqua",italic:false},minecraft:lore=[{text:"爆裂铳专用 · 飞行时间 1",color:"gray",italic:false}],minecraft:fireworks={flight_duration:1,explosions:[{shape:"small_ball",colors:[I;16755200,16776960]}]},minecraft:custom_data={tags:["pd_ammo_eruptor"]}] 1
