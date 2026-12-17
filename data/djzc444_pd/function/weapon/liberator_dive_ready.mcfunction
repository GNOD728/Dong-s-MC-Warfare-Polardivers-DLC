# 飞扑 4.5 秒冷却结束：恢复主手解放者的突进附魔与穿刺组件，亮起附魔光效并播放就绪提示音。
item modify entity @s weapon.mainhand djzc444_pd:liberator_lunge_on
tag @s remove pd_dive_locked
playsound minecraft:entity.experience_orb.pickup player @s ~ ~ ~ 0.35 1.6
