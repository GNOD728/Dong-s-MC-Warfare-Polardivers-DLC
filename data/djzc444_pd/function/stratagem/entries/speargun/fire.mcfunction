# 矛枪开火：只处理主手持有矛枪（pd_wea_speargun）时的弩射击。
execute unless items entity @s weapon.mainhand *[minecraft:custom_data~{tags:["pd_wea_speargun"]}] run return 0

tag @e[tag=pd_spear_new] remove pd_spear_new
tag @e[type=arrow,tag=!pd_spear_tracked,tag=!pd_r36_frag,tag=!pd_sentry_arrow,distance=..10,sort=nearest,limit=1] add pd_spear_new
execute if entity @e[tag=pd_spear_new] run function djzc444_pd:stratagem/entries/speargun/attach
scoreboard players set #rc_lvl djzc444_pd.calc 1
function djzc444_pd:weapon/recoil_apply

# Debug 模式下发射后自动补回 1 支毒矛箭矢
execute if score debug djzc.option matches 1 run give @s minecraft:arrow[minecraft:custom_name={text:"毒矛箭矢",color:"green",italic:false},minecraft:lore=[{text:"矛枪专用 · 落点爆发半径4.5格浓毒雾",color:"gray",italic:false}],minecraft:custom_data={tags:["pd_ammo_spear"]}] 1
