# 每分钟一次：绿色部署信标倒计时（红信标由飞鹰起爆时直接清理）。
scoreboard players remove @e[type=block_display,tag=pd_beam,scores={djzc444_pd.life=1..}] djzc444_pd.life 1
execute as @e[type=block_display,tag=pd_beam,scores={djzc444_pd.life=0}] at @s run function djzc444_pd:stratagem/fx/beam_end
