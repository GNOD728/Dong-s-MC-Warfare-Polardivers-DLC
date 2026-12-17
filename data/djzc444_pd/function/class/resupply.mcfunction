# 极地潜兵死亡后自动补全消耗的解放者子弹、治疗针与金胡萝卜（防止叠加溢出）
scoreboard players set @s djzc444_pd.lib_ammo 400
scoreboard players set @s djzc444_pd.lib_cd 0
scoreboard players set @s djzc444_pd.lib_burst -1
execute unless items entity @s container.* *[minecraft:custom_data~{tags:["pd_liberator"]}] unless items entity @s weapon.offhand *[minecraft:custom_data~{tags:["pd_liberator"]}] run function djzc444_pd:weapon/give_liberator

clear @s *[minecraft:custom_data~{tags:["pd_stim"]}]
function djzc444_pd:weapon/give_stim

clear @s minecraft:golden_carrot
give @s minecraft:golden_carrot 32
tellraw @s [{text:"▌ 极地潜兵  ",color:"gold"},{text:"已自动补满解放者 (400发)、治疗针 (×4) 与金胡萝卜 (×32)。",color:"yellow"}]
