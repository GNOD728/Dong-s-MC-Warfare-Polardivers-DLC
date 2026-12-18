# 车尾 MG-206 重机枪炮手位：常驻 20% 减伤（抗性 I）
# 机枪总成用单条原子 tp 沿半径 0.85 格圆形环道 360° 滑动并平滑跟随鼠标偏航+俯仰（零抽搐），按住空格键 10 发/秒全自动开火！
tag @s add pd_frv_crew_cur
scoreboard players add #f_crew djzc444_pd.calc 1
effect give @s minecraft:resistance 1 0 true

# 单条原子 tp：同时把位置放到圆环上对应点，并让枪口 facing 炮手鼠标指向（走 teleport_duration 平滑插值，绝不与 data modify 打架）
execute at @e[type=horse,tag=pd_frv_cur,limit=1] rotated ~ 0 positioned ^ ^3.38 ^-1.55 rotated as @s rotated ~ 0 positioned ^ ^ ^0.85 rotated as @s as @e[type=block_display,tag=pd_frv_turret] if score @s djzc444_pd.mech_id = #cur_mid djzc444_pd.mech_id run tp @s ~ ~ ~ facing ^ ^ ^10

# 按住空格键全自动 10 发/秒连发（直读键盘包，0 延迟、不受准星/碰撞箱/车速影响）
execute if predicate djzc444_pd:input_jump run function djzc444_pd:stratagem/entries/frv_m102/fire_hmg

# 每 5 tick 刷新炮手 HUD
execute if score #clock djzc444_pd.tick20 matches 0 run function djzc444_pd:stratagem/entries/frv_m102/hud_prep
execute if score #clock djzc444_pd.tick20 matches 5 run function djzc444_pd:stratagem/entries/frv_m102/hud_prep
execute if score #clock djzc444_pd.tick20 matches 10 run function djzc444_pd:stratagem/entries/frv_m102/hud_prep
execute if score #clock djzc444_pd.tick20 matches 15 run function djzc444_pd:stratagem/entries/frv_m102/hud_prep
