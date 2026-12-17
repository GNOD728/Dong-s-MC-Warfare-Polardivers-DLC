# 信标兜底清理：正常流程由起爆/部署立即 kill，这里防止异常中断留下光柱。
scoreboard players remove @e[type=block_display,tag=pd_beam,scores={djzc444_pd.life=1..}] djzc444_pd.life 1
execute as @e[type=block_display,tag=pd_beam,scores={djzc444_pd.life=0}] at @s run function djzc444_pd:stratagem/fx/beam_end
