# 120mm 穿甲高爆弹命中结算：直击 90 伤（重甲 +30 = 120 伤）+ 半径 4.5 格高爆溅射 55 伤（友伤+自伤开启）
particle minecraft:explosion_emitter ~ ~0.2 ~ 0.6 0.4 0.6 0 2 force
particle minecraft:flame ~ ~0.2 ~ 1.4 0.8 1.4 0.14 45 force
particle minecraft:campfire_cosy_smoke ~ ~0.4 ~ 1.6 1.0 1.6 0.06 28 force
playsound minecraft:entity.generic.explode master @a[distance=..88] ~ ~ ~ 1.8 0.65

data modify storage djzc444_pd:stratagem combat set value {owner:0}
execute store result storage djzc444_pd:stratagem combat.owner int 1 run scoreboard players get @s djzc444_pd.owner

# 1) 直击目标判定（最近 1 个命中目标）
tag @e[tag=pd_b_direct] remove pd_b_direct
execute positioned ~ ~-0.8 ~ as @e[type=!#djzc444_pd:ray_ignore,tag=!pd_bastion_gseat,distance=..2.2,sort=nearest,limit=1] unless entity @s[type=player,gamemode=spectator] unless score @s djzc444_pd.mech_id = #sh_mid djzc444_pd.mech_id run tag @s add pd_b_direct
execute as @e[tag=pd_b_direct,limit=1] run function djzc444_pd:stratagem/api/check_heavy
execute as @e[tag=pd_b_direct,limit=1] run function djzc444_pd:stratagem/entries/tank_bastion/shell_direct with storage djzc444_pd:stratagem combat

# 2) 半径 4.5 格高爆溅射（55 伤，排除已吃直击的目标，避免单目标叠加 175 溢出）
function djzc444_pd:stratagem/entries/tank_bastion/shell_blast with storage djzc444_pd:stratagem combat

tag @e[tag=pd_b_direct] remove pd_b_direct
tag @e[tag=pd_is_heavy] remove pd_is_heavy
kill @s
