give @s minecraft:warped_fungus_on_a_stick[minecraft:item_model="minecraft:fishing_rod",minecraft:custom_name=[{text:"AR-23 ",color:"gold",italic:false},{text:"解放者突击步枪",color:"yellow",italic:false}],minecraft:lore=[{text:"右键高速直射 (400发) · 左键突进飞扑 (抗性提升 II · 2.5s冷却)",color:"gray",italic:false}],minecraft:custom_data={tags:["pd_liberator"]},minecraft:enchantments={"minecraft:lunge":2,"djzc444:recoil":1},minecraft:piercing_weapon={},minecraft:minimum_attack_charge=1.0f,minecraft:attribute_modifiers=[{type:"minecraft:attack_speed",id:"djzc444_pd:lib_lunge_cd",amount:-3.6d,operation:"add_value",slot:"mainhand"}],minecraft:unbreakable={}]
scoreboard players set @s djzc444_pd.lib_ammo 400
scoreboard players set @s djzc444_pd.lib_cd 0
scoreboard players set @s djzc444_pd.lib_burst -1
scoreboard players set @s djzc444_pd.dive_cd 0
tag @s remove pd_dive_locked
