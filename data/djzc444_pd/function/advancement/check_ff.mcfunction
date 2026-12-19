# 若施法者被自己的爆炸击杀（Health <= 0），授予隐藏成就「友军误伤不可避免」
execute store result score #ff_hp djzc444_pd.calc run data get entity @s Health 10
execute if score #ff_hp djzc444_pd.calc matches ..0 run advancement grant @s only djzc444_pd:polardivers/friendly_fire
