give @s minecraft:warped_fungus_on_a_stick[minecraft:item_model="minecraft:iron_horse_armor",minecraft:custom_name=[{text:"PLAS-1 ",color:"blue",italic:false},{text:"焦土",color:"aqua",italic:false}],minecraft:lore=[{text:"按住右键连射蓝色等离子束 (350RPM · 20爆炸+7.5直击0~75格衰减)",color:"gray",italic:false},{text:"弹药 20+100 · 同时按 A+D 或空仓自动换弹 (2.5s) · 左键飞扑",color:"yellow",italic:false}],minecraft:custom_data={tags:["pd_scorcher"]},minecraft:enchantments={"minecraft:lunge":2,"djzc444:recoil":1},minecraft:piercing_weapon={},minecraft:minimum_attack_charge=1.0f,minecraft:attribute_modifiers=[{type:"minecraft:attack_speed",id:"djzc444_pd:scorch_lunge_cd",amount:-3.6d,operation:"add_value",slot:"mainhand"}],minecraft:unbreakable={}]
scoreboard players set @s djzc444_pd.scorch_mag 20
scoreboard players set @s djzc444_pd.scorch_res 100
scoreboard players set @s djzc444_pd.scorch_cd 0
scoreboard players set @s djzc444_pd.scorch_rld 0
scoreboard players set @s djzc444_pd.dive_cd 0
tag @s remove pd_dive_locked
