function djzc444_pd:dummy/spawn_base_here
item replace entity @e[type=husk,tag=pd_dummy_new,limit=1] armor.head with minecraft:netherite_helmet[minecraft:unbreakable={},minecraft:trim={material:"minecraft:quartz",pattern:"minecraft:wild"},minecraft:enchantments={"minecraft:protection":5}]
item replace entity @e[type=husk,tag=pd_dummy_new,limit=1] armor.chest with minecraft:netherite_chestplate[minecraft:unbreakable={},minecraft:trim={material:"minecraft:quartz",pattern:"minecraft:wild"},minecraft:enchantments={"minecraft:protection":5}]
item replace entity @e[type=husk,tag=pd_dummy_new,limit=1] armor.legs with minecraft:netherite_leggings[minecraft:unbreakable={},minecraft:trim={material:"minecraft:quartz",pattern:"minecraft:wild"},minecraft:enchantments={"minecraft:protection":5}]
item replace entity @e[type=husk,tag=pd_dummy_new,limit=1] armor.feet with minecraft:iron_boots[minecraft:unbreakable={},minecraft:trim={material:"minecraft:quartz",pattern:"minecraft:wild"},minecraft:enchantments={"minecraft:protection":5}]
data modify entity @e[type=husk,tag=pd_dummy_new,limit=1] CustomName set value {text:"潜兵重甲靶 200.0/200",color:"gold"}
tag @e[type=husk,tag=pd_dummy_new,limit=1] remove pd_dummy_new
