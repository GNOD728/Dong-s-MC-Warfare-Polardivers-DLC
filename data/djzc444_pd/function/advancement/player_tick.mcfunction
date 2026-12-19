# 单名极地潜兵玩家的统计增量同步与常规/累计成就检测（@s = pd_diver 玩家）
# 1) 击杀增量
scoreboard players operation #d djzc444_pd.calc = @s djzc.stat_kill
scoreboard players operation #d djzc444_pd.calc -= @s djzc444_pd.prev_kill
execute if score #d djzc444_pd.calc matches 1.. run scoreboard players operation @s djzc444_pd.stat_kill += #d djzc444_pd.calc
execute if score #d djzc444_pd.calc matches 1.. if score game djzc.gameflow matches 1 run scoreboard players operation @s djzc444_pd.m_kill += #d djzc444_pd.calc
tag @s add pd_adv_self
scoreboard players operation #cur_uid_adv djzc444_pd.uid = @s djzc444_pd.uid
execute if score #d djzc444_pd.calc matches 1.. as @e[tag=pd_sentry] if score @s djzc444_pd.owner = #cur_uid_adv djzc444_pd.uid run advancement grant @a[tag=pd_adv_self,limit=1] only djzc444_pd:polardivers/sentry_kill
execute if score #d djzc444_pd.calc matches 1.. as @e[tag=pd_rocket_sentry] if score @s djzc444_pd.owner = #cur_uid_adv djzc444_pd.uid run advancement grant @a[tag=pd_adv_self,limit=1] only djzc444_pd:polardivers/sentry_kill
tag @s remove pd_adv_self
scoreboard players operation @s djzc444_pd.prev_kill = @s djzc.stat_kill

# 2) 阵亡增量
scoreboard players operation #d djzc444_pd.calc = @s djzc.stat_death
scoreboard players operation #d djzc444_pd.calc -= @s djzc444_pd.prev_death
execute if score #d djzc444_pd.calc matches 1.. run scoreboard players operation @s djzc444_pd.stat_death += #d djzc444_pd.calc
execute if score #d djzc444_pd.calc matches 1.. if score game djzc.gameflow matches 1 run scoreboard players operation @s djzc444_pd.m_death += #d djzc444_pd.calc
scoreboard players operation @s djzc444_pd.prev_death = @s djzc.stat_death

# 3) 胜/负/参战场次增量
scoreboard players operation #d djzc444_pd.calc = @s djzc.fight_win
scoreboard players operation #d djzc444_pd.calc -= @s djzc444_pd.prev_win
execute if score #d djzc444_pd.calc matches 1.. run scoreboard players operation @s djzc444_pd.stat_win += #d djzc444_pd.calc
execute if score #d djzc444_pd.calc matches 1.. if score @s djzc444_pd.m_death matches 0 run advancement grant @s only djzc444_pd:polardivers/zero_death_win
scoreboard players operation @s djzc444_pd.prev_win = @s djzc.fight_win

scoreboard players operation #d djzc444_pd.calc = @s djzc.fight_lost
scoreboard players operation #d djzc444_pd.calc -= @s djzc444_pd.prev_loss
execute if score #d djzc444_pd.calc matches 1.. run scoreboard players operation @s djzc444_pd.stat_loss += #d djzc444_pd.calc
scoreboard players operation @s djzc444_pd.prev_loss = @s djzc.fight_lost

scoreboard players operation #d djzc444_pd.calc = @s djzc.fight
scoreboard players operation #d djzc444_pd.calc -= @s djzc444_pd.prev_fight
execute if score #d djzc444_pd.calc matches 1.. run scoreboard players operation @s djzc444_pd.stat_fight += #d djzc444_pd.calc
scoreboard players operation @s djzc444_pd.prev_fight = @s djzc.fight

# 4) 治疗针使用计数
execute if score @s djzc444_pd.stim_used matches 1.. if score game djzc.gameflow matches 1 run scoreboard players operation @s djzc444_pd.m_stim += @s djzc444_pd.stim_used

# 5) 单场击杀成就（1 / 5 / 10 / 20）
execute if score @s djzc444_pd.m_kill matches 1.. run advancement grant @s only djzc444_pd:polardivers/match_kill1
execute if score @s djzc444_pd.m_kill matches 5.. run advancement grant @s only djzc444_pd:polardivers/match_kill5
execute if score @s djzc444_pd.m_kill matches 10.. run advancement grant @s only djzc444_pd:polardivers/match_kill10
execute if score @s djzc444_pd.m_kill matches 20.. run advancement grant @s only djzc444_pd:polardivers/match_kill20

# 6) 累计成就发放
execute if score @s djzc444_pd.stat_strat matches 1.. run advancement grant @s only djzc444_pd:polardivers/strat1
execute if score @s djzc444_pd.stat_strat matches 25.. run advancement grant @s only djzc444_pd:polardivers/strat25
execute if score @s djzc444_pd.stat_strat matches 100.. run advancement grant @s only djzc444_pd:polardivers/strat100

execute if score @s djzc444_pd.stat_win matches 1.. run advancement grant @s only djzc444_pd:polardivers/win1
execute if score @s djzc444_pd.stat_win matches 25.. run advancement grant @s only djzc444_pd:polardivers/win25
execute if score @s djzc444_pd.stat_win matches 100.. run advancement grant @s only djzc444_pd:polardivers/win100

execute if score @s djzc444_pd.stat_death matches 1.. run advancement grant @s only djzc444_pd:polardivers/death1
execute if score @s djzc444_pd.stat_death matches 10.. run advancement grant @s only djzc444_pd:polardivers/death10
execute if score @s djzc444_pd.stat_death matches 100.. run advancement grant @s only djzc444_pd:polardivers/death100
execute if score @s djzc444_pd.stat_death matches 1000.. run advancement grant @s only djzc444_pd:polardivers/death1000

execute if score @s djzc444_pd.stat_loss matches 1.. run advancement grant @s only djzc444_pd:polardivers/loss1
execute if score @s djzc444_pd.stat_loss matches 10.. run advancement grant @s only djzc444_pd:polardivers/loss10
execute if score @s djzc444_pd.stat_loss matches 100.. run advancement grant @s only djzc444_pd:polardivers/loss100

execute if score @s djzc444_pd.stat_kill matches 1.. run advancement grant @s only djzc444_pd:polardivers/kill1
execute if score @s djzc444_pd.stat_kill matches 10.. run advancement grant @s only djzc444_pd:polardivers/kill10
execute if score @s djzc444_pd.stat_kill matches 100.. run advancement grant @s only djzc444_pd:polardivers/kill100
execute if score @s djzc444_pd.stat_kill matches 1000.. run advancement grant @s only djzc444_pd:polardivers/kill1000

execute if score @s djzc444_pd.stat_fight matches 1.. run advancement grant @s only djzc444_pd:polardivers/fight1
execute if score @s djzc444_pd.stat_fight matches 10.. run advancement grant @s only djzc444_pd:polardivers/fight10
execute if score @s djzc444_pd.stat_fight matches 100.. run advancement grant @s only djzc444_pd:polardivers/fight100
execute if score @s djzc444_pd.stat_fight matches 1000.. run advancement grant @s only djzc444_pd:polardivers/fight1000
