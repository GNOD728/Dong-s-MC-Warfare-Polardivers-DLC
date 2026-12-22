# #lh_heat (0..1000) #lh_sinks #lh_name_id (1=长柄镰, 2=匕首)
scoreboard players operation #lh_deg djzc444_pd.calc = #lh_heat djzc444_pd.calc
scoreboard players operation #lh_deg djzc444_pd.calc /= #10 djzc444_pd.const
data modify storage djzc444_pd:ui lhud set value {name:"LAS-5 长柄镰",bar:"░░░░░░░░░░",color:"green",deg:0,sinks:4}
execute if score #lh_name_id djzc444_pd.calc matches 2 run data modify storage djzc444_pd:ui lhud.name set value "LAS-7 匕首"
execute store result storage djzc444_pd:ui lhud.deg int 1 run scoreboard players get #lh_deg djzc444_pd.calc
execute store result storage djzc444_pd:ui lhud.sinks int 1 run scoreboard players get #lh_sinks djzc444_pd.calc
execute if score #lh_deg djzc444_pd.calc matches 10..19 run data modify storage djzc444_pd:ui lhud.bar set value "█░░░░░░░░░"
execute if score #lh_deg djzc444_pd.calc matches 20..29 run data modify storage djzc444_pd:ui lhud.bar set value "██░░░░░░░░"
execute if score #lh_deg djzc444_pd.calc matches 30..39 run data modify storage djzc444_pd:ui lhud.bar set value "███░░░░░░░"
execute if score #lh_deg djzc444_pd.calc matches 40..49 run data modify storage djzc444_pd:ui lhud.bar set value "████░░░░░░"
execute if score #lh_deg djzc444_pd.calc matches 50..59 run data modify storage djzc444_pd:ui lhud merge value {bar:"█████░░░░░",color:"yellow"}
execute if score #lh_deg djzc444_pd.calc matches 60..69 run data modify storage djzc444_pd:ui lhud merge value {bar:"██████░░░░",color:"yellow"}
execute if score #lh_deg djzc444_pd.calc matches 70..79 run data modify storage djzc444_pd:ui lhud merge value {bar:"███████░░░",color:"yellow"}
execute if score #lh_deg djzc444_pd.calc matches 80..89 run data modify storage djzc444_pd:ui lhud merge value {bar:"████████░░",color:"red"}
execute if score #lh_deg djzc444_pd.calc matches 90..99 run data modify storage djzc444_pd:ui lhud merge value {bar:"█████████░",color:"red"}
execute if score #lh_deg djzc444_pd.calc matches 100.. run data modify storage djzc444_pd:ui lhud merge value {bar:"██████████",color:"red"}
function djzc444_pd:weapon/laser_hud_macro with storage djzc444_pd:ui lhud
