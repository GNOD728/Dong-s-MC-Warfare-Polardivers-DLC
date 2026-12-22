give @s minecraft:warped_fungus_on_a_stick[minecraft:item_model="minecraft:golden_hoe",minecraft:custom_name=[{text:"LAS-5 ",color:"gold",italic:false},{text:"长柄镰",color:"yellow",italic:false}],minecraft:lore=[{text:"按住右键发射200格黄色激光 (15直击/s + 5点燃/s · 预热0.2s)",color:"gray",italic:false},{text:"散热器 1+4 · 过热12.5°/s 散热8.5°/s · 100°自动换散热器 · 左键飞扑",color:"yellow",italic:false}],minecraft:custom_data={tags:["pd_scythe"]},minecraft:enchantments={"minecraft:lunge":2,"djzc444:recoil":1},minecraft:piercing_weapon={},minecraft:minimum_attack_charge=1.0f,minecraft:attribute_modifiers=[{type:"minecraft:attack_speed",id:"djzc444_pd:scythe_lunge_cd",amount:-3.6d,operation:"add_value",slot:"mainhand"}],minecraft:unbreakable={}]
scoreboard players set @s djzc444_pd.scythe_heat 0
scoreboard players set @s djzc444_pd.scythe_sinks 4
scoreboard players set @s djzc444_pd.scythe_warm 0
scoreboard players set @s djzc444_pd.scythe_hold 0
scoreboard players set @s djzc444_pd.scythe_rld 0
scoreboard players set @s djzc444_pd.scythe_tick 0
scoreboard players set @s djzc444_pd.dive_cd 0
tag @s remove pd_dive_locked
