# 刷怪蛋放置后第 1 tick 自动初始化：智能切至召唤者相反阵营、穿戴对应护甲、朝向召唤者并初始化血量记录。
scoreboard players operation @s djzc444_pd.owner = @p djzc444_pd.uid

# 智能识别最近玩家阵营并切换到相反阵营
execute if entity @p[team=CT] run team join T @s
execute if entity @p[team=T] run team join CT @s
execute if entity @p[team=] run team leave @s

# 默认 200 HP，若为 20 血标准靶则设为 20 HP
scoreboard players set @s djzc444_pd.hp_max 200
scoreboard players set @s djzc444_pd.hp_prev 2000
execute if entity @s[tag=pd_dummy_iron20] run attribute @s minecraft:max_health base set 20.0
execute if entity @s[tag=pd_dummy_iron20] run data modify entity @s Health set value 20.0f
execute if entity @s[tag=pd_dummy_iron20] run scoreboard players set @s djzc444_pd.hp_max 20
execute if entity @s[tag=pd_dummy_iron20] run scoreboard players set @s djzc444_pd.hp_prev 200

# 按标签装备对应护甲与初始名称
execute if entity @s[tag=pd_dummy_none] run data modify entity @s CustomName set value {text:"无甲靶 200.0/200",color:"white"}

execute if entity @s[tag=pd_dummy_light] run item replace entity @s armor.head with minecraft:iron_helmet[minecraft:unbreakable={},minecraft:trim={material:"minecraft:quartz",pattern:"minecraft:wild"},minecraft:enchantments={"minecraft:protection":4}]
execute if entity @s[tag=pd_dummy_light] run item replace entity @s armor.chest with minecraft:iron_chestplate[minecraft:unbreakable={},minecraft:trim={material:"minecraft:quartz",pattern:"minecraft:wild"},minecraft:enchantments={"minecraft:protection":5}]
execute if entity @s[tag=pd_dummy_light] run item replace entity @s armor.legs with minecraft:iron_leggings[minecraft:unbreakable={},minecraft:trim={material:"minecraft:quartz",pattern:"minecraft:wild"},minecraft:enchantments={"minecraft:protection":5}]
execute if entity @s[tag=pd_dummy_light] run item replace entity @s armor.feet with minecraft:iron_boots[minecraft:unbreakable={},minecraft:trim={material:"minecraft:quartz",pattern:"minecraft:wild"},minecraft:enchantments={"minecraft:protection":5}]
execute if entity @s[tag=pd_dummy_light] run data modify entity @s CustomName set value {text:"潜兵轻甲靶 200.0/200",color:"yellow"}

execute if entity @s[tag=pd_dummy_medium] run item replace entity @s armor.head with minecraft:iron_helmet[minecraft:unbreakable={},minecraft:trim={material:"minecraft:quartz",pattern:"minecraft:wild"},minecraft:enchantments={"minecraft:protection":5}]
execute if entity @s[tag=pd_dummy_medium] run item replace entity @s armor.chest with minecraft:iron_chestplate[minecraft:unbreakable={},minecraft:trim={material:"minecraft:quartz",pattern:"minecraft:wild"},minecraft:enchantments={"minecraft:protection":5}]
execute if entity @s[tag=pd_dummy_medium] run item replace entity @s armor.legs with minecraft:iron_leggings[minecraft:unbreakable={},minecraft:trim={material:"minecraft:quartz",pattern:"minecraft:wild"},minecraft:enchantments={"minecraft:protection":5}]
execute if entity @s[tag=pd_dummy_medium] run item replace entity @s armor.feet with minecraft:iron_boots[minecraft:unbreakable={},minecraft:trim={material:"minecraft:quartz",pattern:"minecraft:wild"},minecraft:enchantments={"minecraft:protection":5}]
execute if entity @s[tag=pd_dummy_medium] run data modify entity @s CustomName set value {text:"潜兵中甲靶 200.0/200",color:"gold"}

execute if entity @s[tag=pd_dummy_heavy] run item replace entity @s armor.head with minecraft:netherite_helmet[minecraft:unbreakable={},minecraft:trim={material:"minecraft:quartz",pattern:"minecraft:wild"},minecraft:enchantments={"minecraft:protection":5}]
execute if entity @s[tag=pd_dummy_heavy] run item replace entity @s armor.chest with minecraft:netherite_chestplate[minecraft:unbreakable={},minecraft:trim={material:"minecraft:quartz",pattern:"minecraft:wild"},minecraft:enchantments={"minecraft:protection":5}]
execute if entity @s[tag=pd_dummy_heavy] run item replace entity @s armor.legs with minecraft:netherite_leggings[minecraft:unbreakable={},minecraft:trim={material:"minecraft:quartz",pattern:"minecraft:wild"},minecraft:enchantments={"minecraft:protection":5}]
execute if entity @s[tag=pd_dummy_heavy] run item replace entity @s armor.feet with minecraft:iron_boots[minecraft:unbreakable={},minecraft:trim={material:"minecraft:quartz",pattern:"minecraft:wild"},minecraft:enchantments={"minecraft:protection":5}]
execute if entity @s[tag=pd_dummy_heavy] run data modify entity @s CustomName set value {text:"潜兵重甲靶 200.0/200",color:"gold"}

execute if entity @s[tag=pd_dummy_iron20] run item replace entity @s armor.head with minecraft:iron_helmet[minecraft:unbreakable={},minecraft:enchantments={"minecraft:protection":5}]
execute if entity @s[tag=pd_dummy_iron20] run item replace entity @s armor.chest with minecraft:iron_chestplate[minecraft:unbreakable={},minecraft:enchantments={"minecraft:protection":5}]
execute if entity @s[tag=pd_dummy_iron20] run item replace entity @s armor.legs with minecraft:iron_leggings[minecraft:unbreakable={},minecraft:enchantments={"minecraft:protection":5}]
execute if entity @s[tag=pd_dummy_iron20] run item replace entity @s armor.feet with minecraft:iron_boots[minecraft:unbreakable={},minecraft:enchantments={"minecraft:protection":5}]
execute if entity @s[tag=pd_dummy_iron20] run data modify entity @s CustomName set value {text:"铁甲20血靶 20.0/20",color:"aqua"}

tp @s ~ ~ ~ facing entity @p eyes
playsound minecraft:entity.armor_stand.place master @a[distance=..16] ~ ~ ~ 0.9 1.1
tag @s remove pd_dummy_init
