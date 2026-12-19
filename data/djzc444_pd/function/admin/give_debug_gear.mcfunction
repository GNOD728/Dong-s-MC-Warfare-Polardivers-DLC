# Debug 模式快速发放潜兵战备与装备（21..32）
execute unless score debug djzc.option matches 1 run tellraw @s [{text:"▌ 极地潜兵 ",color:"gold"},{text:"✖ 仅限 Debug 模式使用！",color:"red"}]
execute unless score debug djzc.option matches 1 run return run scoreboard players reset @s djzc444_pd.dlc

# 非潜兵单位拿到同样可直接生效，不强行覆盖原兵种标签

# 21: 飞鹰500kg
execute if score @s djzc444_pd.dlc matches 21 run give @s minecraft:snowball[minecraft:item_model="minecraft:redstone",minecraft:custom_name={text:"飞鹰 500kg",color:"red",italic:false},minecraft:lore=[{text:"右键远投 · 落地1.5秒后 10×10×4 起爆",color:"gray",italic:false}],minecraft:custom_data={tags:["pd_ball_eagle"]}] 1

# 22: 飞鹰空袭
execute if score @s djzc444_pd.dlc matches 22 run give @s minecraft:snowball[minecraft:item_model="minecraft:redstone",minecraft:custom_name={text:"飞鹰空袭",color:"red",italic:false},minecraft:lore=[{text:"右键远投 · 按朝向 20×12×6 横扫连环轰炸",color:"gray",italic:false}],minecraft:custom_data={tags:["pd_ball_airstrike"]}] 1

# 23: 轨道凝固汽油弹
execute if score @s djzc444_pd.dlc matches 23 run give @s minecraft:snowball[minecraft:item_model="minecraft:redstone",minecraft:custom_name={text:"轨道凝固汽油弹",color:"red",italic:false},minecraft:lore=[{text:"右键远投 · 3秒预警后 15秒15发斜坠轰炸 + 10秒半径7格虚拟火海",color:"gray",italic:false}],minecraft:custom_data={tags:["pd_ball_napalm"]}] 1

# 24: 哨戒机枪
execute if score @s djzc444_pd.dlc matches 24 run give @s minecraft:snowball[minecraft:item_model="minecraft:emerald",minecraft:custom_name={text:"哨戒机枪",color:"green",italic:false},minecraft:lore=[{text:"右键远投 · 120 RPM 直射 12 伤 · 60 HP",color:"gray",italic:false}],minecraft:custom_data={tags:["pd_ball_sentry"]}] 1

# 25: 火箭哨戒炮
execute if score @s djzc444_pd.dlc matches 25 run give @s minecraft:snowball[minecraft:item_model="minecraft:emerald",minecraft:custom_name={text:"火箭哨戒炮",color:"green",italic:false},minecraft:lore=[{text:"右键远投 · 60 RPM 烟花火箭 30 伤 · 90 HP",color:"gray",italic:false}],minecraft:custom_data={tags:["pd_ball_rocket_sentry"]}] 1

# 26: 毒气地雷
execute if score @s djzc444_pd.dlc matches 26 run give @s minecraft:snowball[minecraft:item_model="minecraft:emerald",minecraft:custom_name={text:"毒气地雷",color:"green",italic:false},minecraft:lore=[{text:"右键远投 · 旋转布撒 24 枚毒气地雷 (15伤/s+恶心缓慢·载具炮台1伤/s·联动防化服)",color:"gray",italic:false}],minecraft:custom_data={tags:["pd_ball_gas_mines"]}] 1

# 27: 爆裂铳
execute if score @s djzc444_pd.dlc matches 27 run give @s minecraft:crossbow[minecraft:custom_name={text:"R-36 爆裂铳",color:"aqua",italic:false},minecraft:lore=[{text:"快速装填 I · 母弹 60 伤 + 12 枚直射破片",color:"gray",italic:false}],minecraft:enchantments={quick_charge:1},minecraft:unbreakable={},minecraft:custom_data={tags:["pd_wea_eruptor"]},charged_projectiles=[{id:"minecraft:firework_rocket",count:1,components:{"minecraft:fireworks":{flight_duration:1,explosions:[{shape:"small_ball",colors:[I;16755200,16776960]}]},"minecraft:custom_data":{tags:["pd_ammo_eruptor"]}}}]]
execute if score @s djzc444_pd.dlc matches 27 run give @s minecraft:firework_rocket[minecraft:custom_name={text:"R-36 母弹",color:"aqua",italic:false},minecraft:lore=[{text:"爆裂铳专用 · 飞行时间 1",color:"gray",italic:false}],minecraft:fireworks={flight_duration:1,explosions:[{shape:"small_ball",colors:[I;16755200,16776960]}]},minecraft:custom_data={tags:["pd_ammo_eruptor"]}] 11

# 28: 反器材步枪
execute if score @s djzc444_pd.dlc matches 28 run give @s minecraft:warped_fungus_on_a_stick[minecraft:item_model="minecraft:spyglass",minecraft:custom_name={text:"反器材步枪",color:"aqua",italic:false},minecraft:lore=[{text:"25发 400格穿盾 20伤(重甲45伤) · 下蹲开镜",color:"gray",italic:false}],minecraft:custom_data={tags:["pd_amr"]},minecraft:unbreakable={}] 1
execute if score @s djzc444_pd.dlc matches 28 run scoreboard players set @s djzc444_pd.amr_ammo 25
execute if score @s djzc444_pd.dlc matches 28 run scoreboard players set @s djzc444_pd.amr_cd 0

# 29: 解放者外骨骼
execute if score @s djzc444_pd.dlc matches 29 run give @s minecraft:snowball[minecraft:item_model="minecraft:lapis_lazuli",minecraft:custom_name={text:"解放者外骨骼",color:"aqua",italic:false},minecraft:lore=[{text:"右键远投 · 鹈鹕号空投双机炮外骨骼 (左右键开火 · Shift下机)",color:"gray",italic:false}],minecraft:custom_data={tags:["pd_ball_mech"]}] 1

# 30: 机炮
execute if score @s djzc444_pd.dlc matches 30 run give @s minecraft:warped_fungus_on_a_stick[minecraft:item_model="minecraft:crossbow",minecraft:custom_name=[{text:"AC-8 ",color:"aqua",italic:false},{text:"机炮",color:"white",italic:false}],minecraft:lore=[{text:"右键开火 (2.5发/s · 后坐力) · 左键切换 穿甲高爆/高射空爆",color:"gray",italic:false},{text:"按住 Shift 蹲下定身装填桥夹 (+5发/1.2s · 10+60发)",color:"yellow",italic:false}],minecraft:enchantments={"djzc444:recoil":1},minecraft:custom_data={tags:["pd_autocannon"]},minecraft:unbreakable={}] 1
execute if score @s djzc444_pd.dlc matches 30 run scoreboard players set @s djzc444_pd.ac_mag 10
execute if score @s djzc444_pd.dlc matches 30 run scoreboard players set @s djzc444_pd.ac_res 60
execute if score @s djzc444_pd.dlc matches 30 run scoreboard players set @s djzc444_pd.ac_cd 0
execute if score @s djzc444_pd.dlc matches 30 run scoreboard players set @s djzc444_pd.ac_mode 0
execute if score @s djzc444_pd.dlc matches 30 run scoreboard players set @s djzc444_pd.ac_rld 0

# 31: 矛枪
execute if score @s djzc444_pd.dlc matches 31 run give @s minecraft:crossbow[minecraft:custom_name={text:"矛枪",color:"aqua",italic:false},minecraft:lore=[{text:"快速装填 III · 直击35(重甲50)穿盾+1.5s缓慢IV · 落点爆发6s毒雾气",color:"gray",italic:false}],minecraft:enchantments={quick_charge:3},minecraft:unbreakable={},minecraft:custom_data={tags:["pd_wea_speargun"]},charged_projectiles=[{id:"minecraft:arrow",count:1,components:{"minecraft:custom_name":{text:"毒矛箭矢",color:"green",italic:false},"minecraft:custom_data":{tags:["pd_ammo_spear"]}}}]]
execute if score @s djzc444_pd.dlc matches 31 run give @s minecraft:arrow[minecraft:custom_name={text:"毒矛箭矢",color:"green",italic:false},minecraft:lore=[{text:"矛枪专用 · 落点爆发半径4.5格浓毒雾",color:"gray",italic:false}],minecraft:custom_data={tags:["pd_ammo_spear"]}] 11

# 32: 潜兵标配全套
execute if score @s djzc444_pd.dlc matches 32 run function djzc444_pd:weapon/give_liberator
execute if score @s djzc444_pd.dlc matches 32 run function djzc444_pd:weapon/give_stim
execute if score @s djzc444_pd.dlc matches 32 run give @s minecraft:golden_carrot 32
execute if score @s djzc444_pd.dlc matches 32 run function djzc444_pd:weapon/give_caller

# 33: 堡垒坦克歼击车
execute if score @s djzc444_pd.dlc matches 33 run give @s minecraft:snowball[minecraft:item_model="minecraft:lapis_lazuli",minecraft:custom_name={text:"堡垒坦克歼击车",color:"aqua",italic:false},minecraft:lore=[{text:"右键远投 · 3人堡垒 (800HP甲18韧9 · 左主炮/右箭矢机枪/空格防空导弹6发 · 双副驾空格探头)",color:"gray",italic:false}],minecraft:custom_data={tags:["pd_ball_bastion"]}] 1

# 34: M-102 快速侦察载具
execute if score @s djzc444_pd.dlc matches 34 run give @s minecraft:snowball[minecraft:item_model="minecraft:lapis_lazuli",minecraft:custom_name={text:"M-102快速侦察载具",color:"aqua",italic:false},minecraft:lore=[{text:"右键远投 · 4人高速突击侦察车 (320HP甲12韧4 · 车顶自动箭矢炮台300发)",color:"gray",italic:false}],minecraft:custom_data={tags:["pd_ball_frv"]}] 1

# 35: 鹈鹕二号空中运输机
execute if score @s djzc444_pd.dlc matches 35 run give @s minecraft:snowball[minecraft:item_model="minecraft:lapis_lazuli",minecraft:custom_name={text:"鹈鹕二号空中运输机",color:"aqua",italic:false},minecraft:lore=[{text:"右键远投 · 可驾驶鹈鹕二号 (400HP甲10韧3 · 1+4乘员 · 机鼻自动机炮50发 · 干扰弹)",color:"gray",italic:false}],minecraft:custom_data={tags:["pd_ball_pelican"]}] 1

# 36: 轨道激光
execute if score @s djzc444_pd.dlc matches 36 run give @s minecraft:snowball[minecraft:item_model="minecraft:redstone",minecraft:custom_name={text:"轨道激光",color:"red",italic:false},minecraft:lore=[{text:"右键远投 · 15s自动索敌激光柱 (20伤/重甲+10/点燃6伤秒)",color:"gray",italic:false}],minecraft:custom_data={tags:["pd_ball_laser"]}] 1

# 37: 飞鹰扫射
execute if score @s djzc444_pd.dlc matches 37 run give @s minecraft:snowball[minecraft:item_model="minecraft:redstone",minecraft:custom_name={text:"飞鹰扫射",color:"red",italic:false},minecraft:lore=[{text:"右键远投 · 0.8s直线扫射26格 (25伤/重甲+10)",color:"gray",italic:false}],minecraft:custom_data={tags:["pd_ball_strafing"]}] 1

# 38: 火焰哨戒炮
execute if score @s djzc444_pd.dlc matches 38 run give @s minecraft:snowball[minecraft:item_model="minecraft:emerald",minecraft:custom_name={text:"火焰哨戒炮",color:"green",italic:false},minecraft:lore=[{text:"右键远投 · 200HP 火焰哨戒炮 (18m火柱 · 摧毁45伤爆炸)",color:"gray",italic:false}],minecraft:custom_data={tags:["pd_ball_flame_sentry"]}] 1

playsound minecraft:entity.item.pickup player @s ~ ~ ~ 0.8 1.2
scoreboard players reset @s djzc444_pd.dlc
scoreboard players enable @s djzc444_pd.dlc
