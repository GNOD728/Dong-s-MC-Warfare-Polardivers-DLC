give @s minecraft:warped_fungus_on_a_stick[minecraft:item_model="djzc444_pd:ar23_liberator",minecraft:custom_name=[{text:"AR-23 ",color:"gold",italic:false},{text:"解放者突击步枪",color:"yellow",italic:false}],minecraft:lore=[{text:"630 RPM · 14伤/发 (绕过受击冷却) · 弹匣 1+8 (45发/匣)",color:"gray",italic:false},{text:"按住右键连射 · 同时按 A+D 主动换弹 (2.0s) · 左键飞扑",color:"yellow",italic:false}],minecraft:custom_data={tags:["pd_liberator"]},minecraft:enchantments={"minecraft:lunge":2,"djzc444:recoil":1},minecraft:piercing_weapon={},minecraft:minimum_attack_charge=1.0f,minecraft:attribute_modifiers=[{type:"minecraft:attack_speed",id:"djzc444_pd:lib_lunge_cd",amount:-3.6d,operation:"add_value",slot:"mainhand"}],minecraft:unbreakable={}]
scoreboard players set @s djzc444_pd.lib_ammo 45
scoreboard players set @s djzc444_pd.lib_mags 8
scoreboard players set @s djzc444_pd.lib_rld 0
scoreboard players set @s djzc444_pd.lib_rpm 0
scoreboard players set @s djzc444_pd.lib_hold 0
scoreboard players set @s djzc444_pd.lib_cd 0
scoreboard players set @s djzc444_pd.lib_burst -1
scoreboard players set @s djzc444_pd.dive_cd 0
tag @s remove pd_dive_locked
