# 机甲驾驶中枢躯干中继受击箱：按 0.1 HP 精度将受损直接同步至主体马 Health，彻底消除马匹受击受惊停滞
execute store result score #hb_hp djzc444_pd.calc run data get entity @s Health 10
execute if score #hb_hp djzc444_pd.calc matches 3000.. run return 0

scoreboard players set #hb_dmg djzc444_pd.calc 3000
scoreboard players operation #hb_dmg djzc444_pd.calc -= #hb_hp djzc444_pd.calc
execute as @e[type=horse,tag=pd_mech_cur,limit=1] at @s run function djzc444_pd:stratagem/entries/mech_emancipator/relay_body_apply
data modify entity @s Health set value 300.0f
