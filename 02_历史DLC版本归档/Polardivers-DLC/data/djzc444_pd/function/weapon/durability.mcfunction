$execute if items entity @s weapon.mainhand *[minecraft:custom_data~{tags:["pd_liberator"]}] run return run item modify entity @s weapon.mainhand {function:"minecraft:set_components",components:{"minecraft:damage":$(damage)}}
$item modify entity @s weapon.offhand {function:"minecraft:set_components",components:{"minecraft:damage":$(damage)}}
